#![allow(warnings)]
mod kafka;

use kafka::consumer_subscription::*;
use kafka::kafka_request::*;
use kafka::kafka_response::*;
use kafka::record_batches::*;
use kaitai::*;

fn read<T: KStruct<Root = T> + 'static>(bytes: Vec<u8>, init: &dyn Fn(&mut T) -> KResult<()>) -> OptRc<T> {
    let io = BytesReader::from(bytes);
    T::read_into_with_init::<_, T>(&io, None, None, init).expect("cannot be read")
}

fn records(batches: &RecordBatches) -> String {
    let mut out = Vec::new();
    for e in batches.entries().iter() {
        if !*e.is_complete().unwrap() {
            out.push(format!("truncated {}", e.truncated().len()));
            continue;
        }
        match e.body().content().as_ref().unwrap() {
            RecordBatches_Body_Content::RecordBatches_LegacyMessage(m) => {
                out.push(format!("legacy {} {}", m.crc(), i64::from(&*m.compression().unwrap())));
            }
            RecordBatches_Body_Content::RecordBatches_RecordBatch(b) => {
                out.push(format!("batch {} {} {}", e.base_offset(), b.crc(), i64::from(&*b.compression().unwrap())));
                for r in b.records().iter() {
                    out.push(format!(
                        "{} {} {}",
                        *r.offset_delta().value().unwrap(),
                        *r.timestamp_delta().value().unwrap(),
                        *r.value().len_value().value().unwrap()
                    ));
                }
            }
            _ => panic!("unknown format"),
        }
    }
    out.join(",")
}

// Unlike the other readers, this one cannot tell whether a body has unread
// bytes: the enum around it does not give access to its stream.
fn main() {
    let input = std::fs::read_to_string(std::env::args().nth(1).unwrap()).unwrap();
    for line in input.lines() {
        let parts: Vec<&str> = line.split(' ').collect();
        let hex = parts[3].trim_matches('-');
        let bytes = (0..hex.len()).step_by(2).map(|i| u8::from_str_radix(&hex[i..i + 2], 16).unwrap()).collect();
        match parts[0] {
            "Q" => {
                let q = read::<KafkaRequest>(bytes, &|_| Ok(()));
                let message = q.message();
                let raw = matches!(message.body().as_ref(), Some(KafkaRequest_Request_Body::Bytes(_)));
                println!("{} {}", message.header().correlation_id(), if raw { "raw" } else { "parsed" });
            }
            "P" => {
                let p = read::<KafkaResponse>(bytes, &|p: &mut KafkaResponse| {
                    p.set_params(parts[1].parse().unwrap(), parts[2].parse().unwrap());
                    Ok(())
                });
                let message = p.message();
                let raw = matches!(message.body().as_ref(), Some(KafkaResponse_Response_Body::Bytes(_)));
                println!("{} {}", message.header().correlation_id(), if raw { "raw" } else { "parsed" });
            }
            "S" => {
                let s = read::<ConsumerSubscription>(bytes, &|_| Ok(()));
                println!("{} {}", s.version(), s.content().topics().len());
            }
            _ => println!("{}", records(&read::<RecordBatches>(bytes, &|_| Ok(())))),
        }
    }
}

package schema

import (
	"fmt"
	"math"
	"strconv"
	"strings"
)

// Versions is an inclusive range of message versions. The zero value is not
// empty: use None.
type Versions struct{ Low, High int }

var None = Versions{0, -1}

const unbounded = math.MaxInt16

func ParseVersions(s string) (Versions, error) {
	s = strings.TrimSpace(s)
	if s == "" || s == "none" {
		return None, nil
	}
	if low, ok := strings.CutSuffix(s, "+"); ok {
		n, err := strconv.Atoi(low)
		return Versions{n, unbounded}, err
	}
	low, high, isRange := strings.Cut(s, "-")
	if !isRange {
		high = low
	}
	l, err := strconv.Atoi(low)
	if err != nil {
		return None, fmt.Errorf("versions %q: %w", s, err)
	}
	h, err := strconv.Atoi(high)
	if err != nil {
		return None, fmt.Errorf("versions %q: %w", s, err)
	}
	return Versions{l, h}, nil
}

func (v Versions) Empty() bool { return v.Low > v.High }

func (v Versions) Intersect(o Versions) Versions {
	r := Versions{max(v.Low, o.Low), min(v.High, o.High)}
	if r.Empty() {
		return None
	}
	return r
}

func (v Versions) Contains(o Versions) bool { return v.Intersect(o) == o }

func (v Versions) String() string {
	switch {
	case v.Empty():
		return "none"
	case v.High == unbounded:
		return fmt.Sprintf("%d+", v.Low)
	case v.Low == v.High:
		return strconv.Itoa(v.Low)
	default:
		return fmt.Sprintf("%d-%d", v.Low, v.High)
	}
}

func (v *Versions) UnmarshalText(b []byte) (err error) {
	*v, err = ParseVersions(string(b))
	return err
}

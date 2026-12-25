package cfradar

import (
    "encoding/json"
    "strings"
    "time"
)

func (b *HijackBody) UnmarshalJSON(data []byte) error {
    var wire struct {
        Events []struct {
            ID         int64    `json:"id"`
            Start      string   `json:"min_hijack_ts"`
            Duration   int64    `json:"duration"`
            Confidence int16    `json:"confidence_score"`
            Hijacker   int64    `json:"hijacker_asn"`
            Victims    []int64  `json:"victim_asns"`
            Prefixes   []string `json:"prefixes"`
        } `json:"events"`
    }
    if err := json.Unmarshal(data, &wire); err != nil {
        return err
    }
    b.Events = nil
    for _, w := range wire.Events {
        ts, _ := time.Parse("2006-01-02T15:04:05", strings.TrimSuffix(w.Start, "Z"))
        e := HijackEvent{
            ID: w.ID, DetectedAt: ts, StartedAt: ts,
            DurationSec: int32(w.Duration), Confidence: w.Confidence,
            HijackerASN: int32(w.Hijacker), Prefixes: w.Prefixes,
        }
        for _, v := range w.Victims {
            e.VictimASNs = append(e.VictimASNs, int32(v))
        }
        b.Events = append(b.Events, e)
    }
    return nil
}
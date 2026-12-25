package cfradar

import "encoding/json"

func (b *OutageResultBody) UnmarshalJSON(data []byte) error {
    type plain OutageAnnotation
    var wire struct {
        Annotations []struct {
            plain
            Outage struct {
                Cause string `json:"outageCause"`
                Type  string `json:"outageType"`
            } `json:"outage"`
        } `json:"annotations"`
    }
    if err := json.Unmarshal(data, &wire); err != nil {
        return err
    }
    b.Annotations = nil
    for _, w := range wire.Annotations {
        a := OutageAnnotation(w.plain)
        a.Reason, a.OutageType = w.Outage.Cause, w.Outage.Type
        b.Annotations = append(b.Annotations, a)
    }
    return nil
}
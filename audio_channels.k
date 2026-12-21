namespace audio_channels;

import std;
import .internal.audio_channels_core;

struct MixSpec {
    src_ch: i64 = 2,
    dst_ch: i64 = 1,
    left:   i64 = 1000,
    right:  i64 = 2000,
}

struct MixResult {
    ok:    bool = false,
    rc:    i64  = 0,
    out_l: i64  = 0,
    out_r: i64  = 0,
}

inline fn channels_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unsupported_channel_layout"; }
    return "unknown_error";
}

inline fn mix_channels(req: MixSpec&) -> MixResult {
    if (req.src_ch != 1 && req.src_ch != 2) || (req.dst_ch != 1 && req.dst_ch != 2) {
        return MixResult { ok: false, rc: 1, .. };
    }
    if req.src_ch == 2 && req.dst_ch == 1 {
        let m = audio_channels_core::clamp_s16((req.left + req.right) / 2);
        return MixResult { ok: true, rc: 0, out_l: m, out_r: m };
    }
    if req.src_ch == 1 && req.dst_ch == 2 {
        let v = audio_channels_core::clamp_s16(req.left);
        return MixResult { ok: true, rc: 0, out_l: v, out_r: v };
    }
    return MixResult { ok: true, rc: 0, out_l: audio_channels_core::clamp_s16(req.left), out_r: audio_channels_core::clamp_s16(req.right) };
}

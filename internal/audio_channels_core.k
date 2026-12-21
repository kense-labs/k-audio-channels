namespace audio_channels_core;

import std;

inline fn clamp_s16(v: i64) -> i64 {
    if v < -32768 { return -32768; }
    if v > 32767 { return 32767; }
    return v;
}

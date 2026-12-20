import std;
import audio_channels from "..";

fn main() {
    var m = audio_channels::MixSpec { src_ch: 2, dst_ch: 1, left: 1000, right: 3000 };
    let r = audio_channels::mix_channels(m);
    assert(r.ok && r.out_l == 2000 && r.out_r == 2000);

    var bad = audio_channels::MixSpec { src_ch: 0, dst_ch: 1, left: 0, right: 0 };
    let e = audio_channels::mix_channels(bad);
    assert(!e.ok && e.rc == 1);
    assert(audio_channels::channels_diagnostic(e.rc) == "unsupported_channel_layout");
    print("E2E OK");
}

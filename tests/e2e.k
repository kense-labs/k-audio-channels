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
    assert(audio_channels::channels_diagnostic(0) == "ok");
    assert(audio_channels::channels_diagnostic(1) == "unsupported_channel_layout");
    assert(audio_channels::channels_diagnostic(99) == "unknown_error");
    var cov_up = audio_channels::MixSpec { src_ch: 1, dst_ch: 2, left: 500, right: 0 };
    let cov_ru = audio_channels::mix_channels(cov_up);
    assert(cov_ru.ok && cov_ru.out_l == 500 && cov_ru.out_r == 500);
    var cov_st = audio_channels::MixSpec { src_ch: 2, dst_ch: 2, left: 300, right: 700 };
    let cov_rs = audio_channels::mix_channels(cov_st);
    assert(cov_rs.ok && cov_rs.out_l == 300 && cov_rs.out_r == 700);
    print("E2E OK");
}

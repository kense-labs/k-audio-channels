import std;
import audio_channels from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for sc in 0..3 {
        for dc in 0..3 {
            var m = audio_channels::MixSpec { src_ch: sc, dst_ch: dc, left: 1000, right: 3000 };
            let res = audio_channels::mix_channels(m);
            let exp = (sc == 1 || sc == 2) && (dc == 1 || dc == 2);
            let exp_l = if sc == 2 && dc == 1 { 2000 } else { 1000 };
            let post = if exp {
                res.rc == 0 && res.out_l == exp_l
            } else {
                res.rc > 0 && res.out_l == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}

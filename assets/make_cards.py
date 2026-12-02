#!/usr/bin/env python3
"""Before/after social cards for the reply-style skill.

Renders v2 by default. v1 text is kept below so those cards can be recreated.
Needs Pillow, a headless Chrome, and the Inter Tight variable font.
"""
import os, subprocess, sys
from PIL import Image

ROOT = os.path.dirname(os.path.abspath(__file__))
OUT = ROOT
FONT = os.environ.get("CARD_FONT", os.path.join(ROOT, "fonts", "InterTight-Variable.ttf"))
WORDMARK = os.path.join(ROOT, "io-wordmark-light-white.svg")

# --- v1 (approved, shorter skill-file example) ---
V1_BEFORE = (
    "I looked through the notes, and I can confirm the job finished cleanly, "
    "so there is nothing else to do unless you want a walkthrough."
)
V1_AFTER = """
<div class="ans">The job finished cleanly.</div>
<div class="line"><span class="emo">✅</span> Nothing is waiting</div>
<div class="line">The notes are in the summary</div>
<div class="q">Want a walkthrough?</div>
"""
V1_PROMPT = ""

# --- v2: same content on both sides, fuller reply style ---
# "Our signup completion is at 40%. What should we cut first?"
V2_PROMPT = "Our signup completion is at 40%. What should we cut first?"
V2_BEFORE = (
    "I looked at the signup numbers, and 40% completion is lower than we'd like, "
    "so there are a few things we could try, although I wouldn't change everything at once. "
    "After going back and forth, I'd probably start by cutting the optional fields on the first screen, "
    "like company size and role, and just keep email and password there, then move the rest to a welcome screen, "
    "since we can always ask again after someone has used the product."
)
V2_AFTER = """
<div class="ans">Cut the optional fields on the first screen.</div>
<div class="line">Company size and role can wait</div>
<div class="line"><span class="emo">✅</span> Keep email and password only</div>
<div class="line">Move the rest to a welcome screen</div>
<div class="line">Ask again after they use the product</div>
<div class="q">Want a first-screen layout?</div>
"""

CSS = """
@font-face{font-family:"Inter Tight";src:url("file://%(font)s") format("truetype");font-weight:100 900;font-display:block}
@font-face{font-family:"Noto Emoji";src:url("file:///usr/share/fonts/truetype/noto/NotoColorEmoji.ttf") format("truetype");font-weight:400;font-display:block}
*{box-sizing:border-box;margin:0;padding:0}
html,body{width:%(w)dpx;height:%(h)dpx;overflow:hidden;background:#000;-webkit-font-smoothing:antialiased}
.frame{position:relative;width:%(w)dpx;height:%(h)dpx;background:#000;color:#fff;font-family:"Inter Tight","Inter",sans-serif;overflow:hidden}
.io{position:absolute;left:%(pad)dpx;top:%(padt)dpx;height:%(ioh)dpx;display:block}
.h{position:absolute;left:%(pad)dpx;right:%(pad)dpx;top:%(ht)dpx;font-weight:700;letter-spacing:-0.05em;word-spacing:0.12em;line-height:.95;font-size:%(hs)dpx}
.prompt{position:absolute;left:%(pad)dpx;right:%(pad)dpx;top:%(pt)dpx;font-weight:500;letter-spacing:-0.03em;line-height:1.2;font-size:%(ps)dpx;color:#8b9296}
.acc{color:#00D0C9}
.cols{position:absolute;left:%(pad)dpx;right:%(pad)dpx;top:%(ct)dpx;bottom:%(cb)dpx;display:flex;gap:%(gap)dpx}
.card{flex:1;background:#141618;border-radius:%(rad)dpx;padding:%(cpad)dpx %(cpadx)dpx;display:flex;flex-direction:column;min-width:0;overflow:hidden}
.card.after{background:#14595a1a;border:1px solid #14595a}
.label{font-weight:600;letter-spacing:0.08em;text-transform:uppercase;font-size:%(ls)dpx;color:#8b9296;margin-bottom:%(lmb)dpx}
.card.after .label{color:#00D0C9}
.before p{font-weight:500;letter-spacing:-0.02em;line-height:1.32;font-size:%(bs)dpx;color:#c9cfd2}
.ans{font-weight:700;letter-spacing:-0.04em;line-height:1.12;font-size:%(as)dpx;margin-bottom:%(amb)dpx}
.line{font-weight:500;letter-spacing:-0.025em;line-height:1.25;font-size:%(is)dpx;margin-bottom:%(imb)dpx;color:#f1f3f3}
.emo{font-family:"Noto Emoji","Noto Color Emoji","Inter Tight",sans-serif;margin-right:10px}
.q{font-weight:600;letter-spacing:-0.03em;font-size:%(is)dpx;color:#00D0C9;margin-top:auto;padding-top:%(imb)dpx}
.foot{position:absolute;left:%(pad)dpx;right:%(pad)dpx;bottom:%(padb)dpx;font-weight:500;letter-spacing:-0.02em;color:#8b9296;font-size:%(fs)dpx}
"""

def page(body, **kv):
    return (
        "<!DOCTYPE html><html><head><meta charset='utf-8'>"
        f"<style>{CSS % kv}</style></head>"
        f"<body><div class='frame'><img class='io' src='file://{WORDMARK}'>{body}</div></body></html>"
    )


def render(name, w, h, html, scale):
    hp = os.path.join(OUT, f"_{name}.html")
    out = os.path.join(OUT, f"{name}.png")
    with open(hp, "w") as f:
        f.write(html)
    subprocess.run(
        [
            "google-chrome",
            "--headless=new",
            "--no-sandbox",
            "--disable-gpu",
            "--hide-scrollbars",
            f"--force-device-scale-factor={scale}",
            f"--window-size={w},{h}",
            "--virtual-time-budget=3000",
            f"--screenshot={out}",
            f"file://{hp}",
        ],
        check=True,
        capture_output=True,
    )
    return out


def keys(kv):
    kv = dict(kv)
    kv["as"] = kv.pop("as_")
    kv["is"] = kv.pop("is_")
    return kv


def body_html(before, after, prompt=""):
    prompt_el = f'<div class="prompt">{prompt}</div>' if prompt else ""
    return f"""
<div class="h">Answer <span class="acc">first.</span></div>
{prompt_el}
<div class="cols">
  <div class="card before">
    <div class="label">Before</div>
    <p>{before}</p>
  </div>
  <div class="card after">
    <div class="label">After</div>
    {after}
  </div>
</div>
<div class="foot">A reply-style skill for AI agents, from Intelligent Objects</div>
"""


def wide(name, before, after, prompt, kv):
    w, h = 1920, 1080
    html = page(body_html(before, after, prompt), **keys(kv))
    out = render(name, w, h, html, scale=2)
    print(out, Image.open(out).size)
    return out


def github(name, before, after, prompt, kv):
    w, h = 1280, 640
    html = page(body_html(before, after, prompt), **keys(kv))
    tmp = render(name + "@2x", w, h, html, scale=2)
    im = Image.open(tmp)
    final = os.path.join(OUT, f"{name}.png")
    im.resize((1280, 640), Image.Resampling.LANCZOS).save(final, "PNG", optimize=True)
    print(tmp, im.size)
    print(final, Image.open(final).size)
    os.remove(tmp)
    return final


# Option A: prompt line under the headline, 4 bullets. Slightly tighter type.
WIDE_A = dict(
    font=FONT, w=1920, h=1080, pad=120, padt=80, padb=64, ioh=64,
    ht=186, hs=88, pt=292, ps=32, ct=360, cb=140, gap=36, rad=32,
    cpad=36, cpadx=44, ls=18, lmb=16, bs=28, as_=36,
    amb=20, is_=28, imb=10, fs=26,
)
GH_A = dict(
    font=FONT, w=1280, h=640, pad=56, padt=36, padb=32, ioh=38,
    ht=96, hs=52, pt=160, ps=20, ct=198, cb=70, gap=20, rad=20,
    cpad=20, cpadx=24, ls=12, lmb=8, bs=17, as_=22,
    amb=10, is_=17, imb=5, fs=15,
)

# Option B: no prompt line, a little more type size if A feels cramped.
WIDE_B = dict(
    font=FONT, w=1920, h=1080, pad=120, padt=88, padb=64, ioh=68,
    ht=210, hs=96, pt=0, ps=0, ct=350, cb=140, gap=36, rad=32,
    cpad=36, cpadx=44, ls=18, lmb=16, bs=29, as_=38,
    amb=20, is_=29, imb=11, fs=26,
)
GH_B = dict(
    font=FONT, w=1280, h=640, pad=56, padt=38, padb=32, ioh=40,
    ht=106, hs=56, pt=0, ps=0, ct=188, cb=70, gap=20, rad=20,
    cpad=22, cpadx=24, ls=12, lmb=8, bs=18, as_=23,
    amb=10, is_=18, imb=6, fs=15,
)


if __name__ == "__main__":
    mode = sys.argv[1] if len(sys.argv) > 1 else "v2"
    if mode == "v2":
        wide("social-card-before-after-1920x1080-draft-a", V2_BEFORE, V2_AFTER, V2_PROMPT, WIDE_A)
        github("github-social-preview-1280x640-draft-a", V2_BEFORE, V2_AFTER, V2_PROMPT, GH_A)
        wide("social-card-before-after-1920x1080-v2b", V2_BEFORE, V2_AFTER, "", WIDE_B)
        github("github-social-preview-1280x640-v2b", V2_BEFORE, V2_AFTER, "", GH_B)
    elif mode == "v1":
        # Recreate the approved v1 cards only if explicitly asked.
        wide("social-card-before-after-1920x1080-v1", V1_BEFORE, V1_AFTER, "", dict(
            font=FONT, w=1920, h=1080, pad=120, padt=96, padb=72, ioh=72,
            ht=230, hs=108, pt=0, ps=0, ct=420, cb=160, gap=40, rad=36,
            cpad=48, cpadx=52, ls=22, lmb=28, bs=36, as_=48,
            amb=36, is_=34, imb=18, fs=28,
        ))
        github("github-social-preview-1280x640-v1", V1_BEFORE, V1_AFTER, "", dict(
            font=FONT, w=1280, h=640, pad=64, padt=44, padb=40, ioh=44,
            ht=118, hs=64, pt=0, ps=0, ct=210, cb=86, gap=24, rad=24,
            cpad=28, cpadx=32, ls=14, lmb=16, bs=24, as_=30,
            amb=18, is_=22, imb=10, fs=18,
        ))

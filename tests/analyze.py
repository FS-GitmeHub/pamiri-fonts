"""Judge the rendered images of one platform. Same rules on every platform.

For each font (one folder of NNNN.png + meta.json, in the order of strings.txt):
  renders    ink is present
  no_tofu    no .notdef and no silent fallback to another font (macOS CoreText reports runs;
             Windows checks the font's own character map)
  separated  every accent is its own shape: components(letter+accents) >= components(letter) + accents
  joined     (CoreText only) letters without a Unicode code point come out as one glyph

Usage: python analyze.py RENDER_ROOT forms.json strings.txt PLATFORM OUT_DIR
"""
import json, os, sys
import numpy as np
from PIL import Image
from scipy import ndimage


def comps(path):
    a = np.array(Image.open(path).convert("L")) < 160
    return ndimage.label(a)[1], a.any()


def sheet(folder, forms, out_png):
    tiles = []
    for i in range(len(forms)):
        im = Image.open(os.path.join(folder, f"{i:04d}.png")).convert("L")
        a = np.array(im) < 200; ys, xs = np.nonzero(a)
        if len(ys): im = im.crop((max(xs.min() - 8, 0), 40, min(xs.max() + 8, im.width), 440))
        tiles.append(im.resize((max(1, im.width * 60 // 400), 60)))
    cols = 20; rows = -(-len(tiles) // cols); tw = max(t.width for t in tiles) + 6
    sh = Image.new("L", (cols * tw, rows * 64), 255)
    for k, t in enumerate(tiles): sh.paste(t, ((k % cols) * tw + 3, (k // cols) * 64 + 2))
    sh.save(out_png)


def main(root, forms_json, strings_txt, platform, out):
    forms = json.load(open(forms_json, encoding="utf-8"))
    strings = open(strings_txt, encoding="utf-8").read().split("\n")[:-1]
    idx = {s: i for i, s in enumerate(strings)}
    os.makedirs(os.path.join(out, "sheets"), exist_ok=True)
    summary = {}
    for font in sorted(os.listdir(root)):
        d = os.path.join(root, font)
        if not os.path.isdir(d): continue
        meta = json.load(open(os.path.join(d, "meta.json"), encoding="utf-8-sig"))
        if isinstance(meta, dict): meta = [meta]
        cache = {}
        def c(s):
            if s not in cache: cache[s] = comps(os.path.join(d, f"{idx[s]:04d}.png"))
            return cache[s]
        fails = {}
        for f in forms:
            t = f["text"]; m = meta[idx[t]]; n, ink = c(t); problems = []
            if not ink: problems.append("blank")
            if m.get("notdef") or m.get("fallback"): problems.append("fallback/tofu")
            if not f["exempt"]:
                nb, _ = c(f["base"])
                if n < nb + f["marks"]: problems.append(f"accent touches ({n}/{nb + f['marks']} shapes)")
            if f["sequence"] and m.get("glyphs", -1) not in (-1, 1): problems.append(f"not joined ({m['glyphs']} glyphs)")
            if problems: fails[t] = problems
        summary[font] = {"checked": len(forms), "passed": len(forms) - len(fails), "fails": fails}
        sheet(d, forms, os.path.join(out, "sheets", f"{font}.png"))
    json.dump(summary, open(os.path.join(out, f"summary-{platform}.json"), "w"), ensure_ascii=False, indent=1)
    tot = sum(v["checked"] for v in summary.values()); ok = sum(v["passed"] for v in summary.values())
    fonts_ok = sum(1 for v in summary.values() if not v["fails"])
    lines = [f"## {platform}: {fonts_ok}/{len(summary)} fonts fully correct, {ok}/{tot} letter forms correct", ""]
    for font, v in summary.items():
        if v["fails"]: lines.append(f"- **{font}**: " + "; ".join(f"{k} ({', '.join(p)})" for k, p in v["fails"].items()))
    open(os.path.join(out, f"summary-{platform}.md"), "w", encoding="utf-8").write("\n".join(lines) + "\n")
    print("\n".join(lines[:40]))


if __name__ == "__main__":
    main(*sys.argv[1:6])

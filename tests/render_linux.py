"""Linux / Android / Chrome engine: HarfBuzz shaping + FreeType rasteriser.
Usage: python render_linux.py FONT.ttf strings.txt OUTDIR"""
import sys, os, json
import numpy as np, uharfbuzz as hb, freetype
from PIL import Image

def main(font, strings, out, size=120, W=600, H=480, BASE=330):
    os.makedirs(out, exist_ok=True)
    face = hb.Face(hb.Blob.from_file_path(font)); hf = hb.Font(face)
    ft = freetype.Face(font); ft.set_pixel_sizes(0, size); s = size / face.upem
    meta = []
    for i, t in enumerate(open(strings, encoding="utf-8").read().split("\n")[:-1]):
        b = hb.Buffer(); b.add_str(t); b.guess_segment_properties(); hb.shape(hf, b)
        img = np.zeros((H, W), np.uint8); x = 60.0
        for inf, p in zip(b.glyph_infos, b.glyph_positions):
            ft.load_glyph(inf.codepoint, freetype.FT_LOAD_DEFAULT | freetype.FT_LOAD_NO_HINTING); ft.glyph.render(freetype.FT_RENDER_MODE_NORMAL)
            bm = ft.glyph.bitmap
            if bm.width and bm.rows:
                a = np.array(bm.buffer, np.uint8).reshape(bm.rows, bm.pitch)[:, :bm.width]
                l = int(round(x + p.x_offset * s)) + ft.glyph.bitmap_left; tp = BASE - int(round(p.y_offset * s)) - ft.glyph.bitmap_top
                y0, x0, y1, x1 = max(tp, 0), max(l, 0), min(tp + bm.rows, H), min(l + bm.width, W)
                if y1 > y0 and x1 > x0: img[y0:y1, x0:x1] = np.maximum(img[y0:y1, x0:x1], a[y0 - tp:y1 - tp, x0 - l:x1 - l])
            x += p.x_advance * s
        Image.fromarray(255 - img).save(os.path.join(out, f"{i:04d}.png"))
        meta.append({"glyphs": len(b.glyph_infos), "notdef": any(g.codepoint == 0 for g in b.glyph_infos), "fallback": False})
    json.dump(meta, open(os.path.join(out, "meta.json"), "w"))

if __name__ == "__main__":
    main(*sys.argv[1:4])

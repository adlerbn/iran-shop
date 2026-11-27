"""Rasterize the editable mark on macOS (sips and Pillow)."""
from pathlib import Path
import subprocess

from PIL import Image

assets = Path(__file__).resolve().parents[1] / "assets" / "branding"
foreground = assets / "foreground.png"
subprocess.run(["sips", "-s", "format", "png", str(assets / "iran-shop.svg"),
                "--out", str(foreground)], check=True)
mark = Image.open(foreground).convert("RGBA")
canvas = Image.new("RGBA", mark.size, "#191919")
canvas.alpha_composite(mark)
canvas.convert("RGB").save(assets / "launcher.png")
# Preserve the interior arch and diamond as cutouts when Android recolors the mark.
alpha = Image.new("L", mark.size)
alpha.putdata([round(a * max(0, min(1, (g - 100) / 132)))
               for _, g, _, a in mark.getdata()])
mono = Image.new("RGBA", mark.size, "white")
mono.putalpha(alpha)
mono.save(assets / "monochrome.png")

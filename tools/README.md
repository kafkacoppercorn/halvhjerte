# Halvhjerte tools

Run these commands from the repository root with Python 3. The game already
contains the packed artwork and terrain, so you can play without running them.

## Refresh the five island maps

    python3 tools/islands/render.py

[render.py](islands/render.py) replaces the five labelled PNGs in
[design/islands](../design/islands/) and leaves the cartridge untouched.
It needs PICO-8. Set `PICO8` to the executable or app bundle if the script
can't find it on `PATH` or in the usual macOS locations.

The maps began as design studies. Today [atlas.lua](islands/atlas.lua) uses
the game's own landing and shore code to draw each island one screen at a
time. It hides the sailor but keeps the boat, inhabitants and landmarks.
Python stitches the 80 screens together and adds the coordinate borders.

## Rebuild cartridge data

**Both commands below write directly to [halvhjerte.p8](../halvhjerte.p8).**
They save PICO-8 code space by preparing data ahead of time. Run only the
one you need and review the cartridge diff afterward.

- `python3 tools/landscapes.py` packs the first three terrain patch lists
  from [landscapes.lua](islands/landscapes.lua) beside the ocean texture.
  The rest of that file preserves the original studies. Edit
  [terrain.lua](../src/terrain.lua) for all five coastlines and the patches
  on islands 4 and 5. After changing terrain, refresh the maps above.
- `python3 tools/ending.py` builds the matching half-hearts and shared
  speech bubble from the boy's bubble, draws the walking sprites and
  records 128 pairs of poses for the reunion. [ending.lua](../src/ending.lua)
  plays those poses and handles the fade and title card.

## Rebuild the cover label

    python3 tools/cover.py

[cover.py](cover.py) uses FFmpeg to read the original 384×384 glitched
river frame in [design/cover/cover.png](../design/cover/cover.png). It writes the
128×128 release label to [design/cover/cover.p8](../design/cover/cover.p8). Each 3×3
block contributes its most common colour. Ties favour the centre pixel,
then the first tied colour in reading order.

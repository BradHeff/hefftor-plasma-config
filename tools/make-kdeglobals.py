#!/usr/bin/env python3
"""Write common/etc/xdg/kdeglobals and tiling/etc/xdg/kdeglobals.

    tools/make-kdeglobals.py PATH/TO/HefftorDark.colors

Each is tools/kdeglobals.head (with the edition's global theme) followed by
the colour scheme's [Colors:*], [ColorEffects:*] and [WM] groups, which is
where KDE apps read their colours from.
"""
import os
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
KEEP = ("[Colors:", "[ColorEffects:", "[WM]")


def scheme_groups(path):
    out, keep = [], False
    for line in open(path):
        if line.startswith("["):
            keep = line.startswith(KEEP)
        if keep:
            out.append(line)
    return "".join(out)


def main():
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    colours = scheme_groups(sys.argv[1])
    head = open(os.path.join(ROOT, "tools", "kdeglobals.head")).read()
    # The scheme's [WM] group replaces the head's, so the title font moves into it
    wm_font = "activeFont=Roboto,11,-1,5,600,0,0,0,0,0,0,0,0,0,0,1\n"
    head = head.replace("[WM]\n" + wm_font, "")
    colours = colours.replace("[WM]\n", "[WM]\n" + wm_font)
    for edition, lnf in (("common", "com.hefftorlinux.desktop"), ("tiling", "com.hefftorlinux.tiling")):
        path = os.path.join(ROOT, edition, "etc", "xdg", "kdeglobals")
        os.makedirs(os.path.dirname(path), exist_ok=True)
        with open(path, "w") as f:
            f.write(head.replace("@LNF@", lnf).rstrip("\n") + "\n\n" + colours.rstrip("\n") + "\n")
        print("wrote", path)


if __name__ == "__main__":
    main()

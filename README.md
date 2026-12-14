# hefftor-plasma-config

Defaults for the two KDE Plasma editions of HefftorLinux. One repo, two packages:

- `hefftor-plasma-config-git`: Hefftorlinux-Plasma. Stock Plasma 6 on Wayland in Hefftor-Dark, bottom panel.
- `hefftor-plasma-tiling-config-git`: Hefftorlinux-Plasma-Tiling. The same look plus automatic tiling from
  [HyprKwin](https://github.com/DGBooth/HyprKwin) by dgbooth (GPL-3.0-or-later), a slim top panel and
  Hyprland-style keys.

The two packages conflict with each other: each one owns the same files in /etc/xdg.

## Layout

- `common/` goes into both packages.
- `tiling/` goes on top of `common/` in the tiling package only (files with the same path replace common's).
- `lnf/` holds the Plasma global themes. `com.hefftorlinux.desktop` goes in both packages,
  `com.hefftorlinux.tiling` only in the tiling one. Each has the first-login panel layout
  (`contents/layouts/org.kde.plasma.desktop-layout.js`), the splash screen and the theme defaults.

## How the defaults reach a new user

- Colours, icons, cursor, fonts, widget style, window decoration and the global theme are set in
  `/etc/xdg/kdeglobals`, `kwinrc`, `kcminputrc`, `plasmarc`, `ksplashrc` and `konsolerc`. KDE reads
  /etc/xdg under the user's own files, so anything a user changes still wins.
- Plasma builds the panel at first login from the layout script of the global theme named in
  `/etc/xdg/kdeglobals` (`[KDE] LookAndFeelPackage`).
- GTK apps get Hefftor-Dark from the skel `gtk-3.0`/`gtk-4.0` settings.
- Tiling only: `/etc/xdg/kwinrc` turns on the HyprKwin script and its animations effect.
  `hefftor-hyprkwin-keys` runs once at first login and hands Plasma's clashing shortcuts
  (Meta+1…0, Meta+Left, Meta+Tab, …) to HyprKwin with HyprKwin's own tool, which backs the old ones up first.

## Colours

`common/etc/xdg/kdeglobals` carries the Hefftor-Dark colour groups, because KDE apps read their colours from
kdeglobals, not from the scheme file. After changing the colours in hefftor-dark-theme, run

    tools/make-kdeglobals.py ../hefftor-dark-theme/themes/kde/color-schemes/HefftorDark.colors

and commit the result.

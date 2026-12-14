// HefftorLinux: first-login layout for Hefftorlinux-Plasma-Tiling.
// A slim top bar in the Hyprland style: menu and workspaces on the left,
// clock in the middle, tray on the right. HyprKwin tiles the space below.
var wallpaper = "file:///usr/share/backgrounds/hefftorlinux_4k/stary-night.jpg";

var allDesktops = desktops();
for (var i = 0; i < allDesktops.length; i++) {
    var d = allDesktops[i];
    d.wallpaperPlugin = "org.kde.image";
    d.currentConfigGroup = ["Wallpaper", "org.kde.image", "General"];
    d.writeConfig("Image", wallpaper);
}

var panel = new Panel;
panel.location = "top";
panel.height = 2 * Math.ceil(gridUnit * 1.6 / 2);
panel.floating = false;

var menu = panel.addWidget("org.kde.plasma.kickoff");
menu.currentConfigGroup = ["General"];
menu.writeConfig("icon", "/usr/share/pixmaps/hefftorlinux.svg");

var pager = panel.addWidget("org.kde.plasma.pager");
pager.currentConfigGroup = ["General"];
pager.writeConfig("displayedText", "Number");
pager.writeConfig("showWindowIcons", false);

panel.addWidget("org.kde.plasma.windowlist");
panel.addWidget("org.kde.plasma.panelspacer");

var clock = panel.addWidget("org.kde.plasma.digitalclock");
clock.currentConfigGroup = ["Appearance"];
clock.writeConfig("showDate", true);
clock.writeConfig("dateDisplayFormat", "BesideTime");

panel.addWidget("org.kde.plasma.panelspacer");
panel.addWidget("org.kde.plasma.systemtray");

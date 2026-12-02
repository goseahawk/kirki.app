# kirki: Flatpak apps, from Flathub. Sourced when the desktop starts (webtop's startwm_wayland.sh
# reads /etc/xdg/plasma-workspace/env). Apps go in the account's own Flatpak installation, in its
# home folder (/config), so they're kept when kirki is updated; that's why Flathub is added for the
# account rather than system-wide (Discover installs where the remote is).
if command -v flatpak >/dev/null 2>&1; then
  # the apps' menu entries and icons (XDG_DATA_DIRS)
  # shellcheck disable=SC1091
  [ -r /etc/profile.d/flatpak.sh ] && . /etc/profile.d/flatpak.sh
  flatpak remote-add --user --if-not-exists flathub /usr/share/kirkus/flathub.flatpakrepo >/dev/null 2>&1 || true
fi

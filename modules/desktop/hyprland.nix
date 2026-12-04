# The compositor and the session plumbing around it. Nothing specific to the
# ii rice lives here; that is the ii aspect (desktop/ii/).
#
# Hyprland and Mesa come from nixpkgs, so update-system moves them along with
# everything else. ~/.config/hypr is written for 0.57, which nixos-unstable
# ships (0.57.1 at 1d06008, 2026-11-03); before that, a bridge took Hyprland
# from its own flake and hyprland.cachix.org.
_: {
  flake.nixosModules.hyprland = {pkgs, ...}: {
    programs.hyprland = {
      enable = true;
      # nixpkgs builds Hyprland with UWSM support; turning it off would
      # recompile Hyprland on every update. This only adds UWSM, a
      # "Hyprland (UWSM)" session and dbus-broker (as on Arch): the default
      # session stays plain Hyprland (desktop/ii/session.nix), since ii breaks
      # under UWSM.
      withUWSM = true;
    };

    # The NixOS module also registers the PAM service hyprlock authenticates
    # against -- the part that never works when hyprlock comes from a
    # standalone home-manager install.
    programs.hyprlock.enable = true;

    # No realtime main thread. With rtkit, Hyprland runs SCHED_RR under
    # RLIMIT_RTTIME (SIGXCPU at 150 ms, SIGKILL at 200 ms). Its SIGXCPU handler
    # can only run once the thread leaves the kernel, so a stall of more than
    # 200 ms inside it (memory pressure, swap-in: `unclog` 2026-11-07) killed the
    # compositor with no crash report and start-hyprland fell back to safe mode.
    # It has to be in the environment before Hyprland starts (PAM env via SDDM).
    environment.sessionVariables.HYPRLAND_NO_RT = "1";

    security.polkit.enable = true; # the ii shell brings its own agent
    # Unlocked at login: SDDM's PAM stack includes login's, which this sets up.
    services.gnome.gnome-keyring.enable = true;

    xdg.portal.extraPortals = [
      pkgs.xdg-desktop-portal-gtk
      pkgs.kdePackages.xdg-desktop-portal-kde
    ];
  };
}

_: {
  flake.modules.nixos.noctalia =
    { ... }:
    {
      # Launched by the existing Hyprland start hook, not by a second user service.
      programs.noctalia.enable = true;
    };

  flake.modules.homeManager.noctalia =
    { pkgs, ... }:

    {
      # Keep the old recording shortcuts without relying on the ii scripts.
      home.packages = [
        pkgs.wf-recorder # Also available to the recorder plugin.
        (pkgs.writeShellApplication {
          name = "noctalia-record";
          runtimeInputs = with pkgs; [
            wf-recorder
            slurp
            jq
            hyprland
            procps
            libnotify
            xdg-user-dirs
          ];
          text = ''
            if pgrep -x wf-recorder >/dev/null; then
              pkill -INT -x wf-recorder
              notify-send "Recorder" "Recording stopped"
              exit 0
            fi
            args=()
            fullscreen=false
            for arg in "$@"; do
              case "$arg" in
                --fullscreen) fullscreen=true ;;
                --sound) args+=(--audio) ;;
                *) exit 2 ;;
              esac
            done
            if "$fullscreen"; then
              output=$(hyprctl monitors -j | jq -r '.[] | select(.focused) | .name')
              args+=(-o "$output")
            else
              region=$(slurp) || exit 0
              args+=(-g "$region")
            fi
            directory="$(xdg-user-dir VIDEOS)"
            mkdir -p "$directory"
            exec wf-recorder "''${args[@]}" --pixel-format yuv420p -f "$directory/recording_$(date +%Y-%m-%d_%H.%M.%S).mp4"
          '';
        })
      ];

      xdg.configFile."noctalia/config.toml".text = builtins.readFile ./config.toml;
    };
}

_: {
  flake.modules.nixos.laptop-power =
    { pkgs, ... }:
    {
      powerManagement = {
        enable = true;
        powertop.enable = false;
      };

      services = {
        tlp.enable = false;
        power-profiles-daemon.enable = true;
        thermald.enable = true;
        upower.enable = true;
      };

      # Apply the power profile at startup, even without a D-Bus client.
			# i think this behaviour is so BS
      systemd.services.power-profiles-daemon.wantedBy = [ "graphical.target" ];

      # Let HWP choose the lowest supported P-state instead of imposing a
      # high minimum. Keep the maximum and turbo boost available to PPD.
      systemd.tmpfiles.rules = [
        "w /sys/devices/system/cpu/intel_pstate/min_perf_pct - - - - 0"
      ];

      networking.networkmanager.wifi.powersave = true;

      # Diagnostic only; never run automatic PowerTOP tuning at boot.
      environment.systemPackages = [ pkgs.powertop ];
    };
}

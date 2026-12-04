{ self, inputs, ... }: {

  # This is your system configuration entry-point
  flake.nixosConfigurations.larptop = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.nixosModules.larptopHardware
    ];
  };

  # This is your configuration.nix, a place where you configure your system
  # You can place it in a separate file.
  flake.nixosModules.larptopModule =
    { pkgs, ... }:

    /*
      Configuration for my HP Probook 440 G8 laptop
      Specs:
      CPU           11th Gen i7-1165G7
      GPU           Intel Xeon (integrated graphics)
      RAM           8 GB (7.44 GiB)
      SSD           512 GB
    */

    {
      imports = [
        ../../../stuff/core.nix
        ../../../stuff/users.nix
        ../../../stuff/nix.nix
        ../../../stuff/fonts.nix
        ../../../stuff/locale.nix
        ../../../stuff/desktop.nix
        ../../../stuff/development.nix
      ];

      networking.hostName = "bfg9k";

      boot.loader.systemd-boot.enable = true;
      boot.loader.efi.canTouchEfiVariables = true;
      boot.kernelPackages = pkgs.linuxPackages_latest;

      boot.plymouth = {
        enable = true;
      };

      boot.consoleLogLevel = 3;
      # boot.initrd.verbose = false;

      systemd.services.disable-fingerprint-usb = {
        wantedBy = [ "multi-user.target" ];

        serviceConfig.Type = "oneshot";

        script = ''
          echo 1 > /sys/bus/usb/devices/usb3/3-0:1.0/usb3-port7/disable
        '';
      };

      hardware = {
        cpu.intel.updateMicrocode = true;
        graphics = {
          enable = true;
          extraPackages = with pkgs; [
            intel-media-driver
          ];
        };
        bluetooth.enable = true;
      };

      environment.sessionVariables = {
        LIBVA_DRIVER_NAME = "iHD";
      };

      # ram is quite tight, 8 gb wont cut it
      swapDevices = [
        {
          device = "/var/lib/swapfile";
          size = 12 * 1024;
        }
      ];

      zramSwap = {
        enable = true;
        memoryPercent = 50;
        priority = 100;
        algorithm = "lz4";
      };

      powerManagement = {
        enable = true;
        powertop.enable = true;
      };
      services = {
        # auto-cpufreq = {
        #   enable = true;
        #   settings = {
        #     battery = {
        #       governor = "powersave";
        #       turbo = "auto";
        #     };
        #     charger = {
        #       governor = "performance";
        #       turbo = "auto";
        #     };
        #   };
        # };
        tlp = {
          enable = true;
          settings = {
            CPU_SCALING_GOVERNOR_ON_AC = "performance";
            CPU_SCALING_GOVERNOR_ON_BAT = "powersave";
            CPU_ENERGY_PERF_POLICY_ON_BAT = "power";
            CPU_ENERGY_PERF_POLICY_ON_AC = "performance";
          };
        };

        earlyoom = {
          enable = true;
          freeMemThreshold = 5;
          freeSwapThreshold = 5;
        };
        thermald.enable = true;
        upower.enable = true;
        udev.extraRules = ''
          SUBSYSTEM=="usb", KERNEL=="3-7", ATTR{authorized}="0"
        '';
      };

      boot.kernelParams = [
        "resume_offset=16818176"
        "mem_sleep_default=s2idle"
        "quiet"
        "rd.udev.log_level=3"
        "rd.systemd.show_status=auto"
      ];
      boot.resumeDevice = "/dev/disk/by-uuid/9847502b-880d-40d9-af61-402f40f2c744";

      system.stateVersion = "25.11";
    };
}

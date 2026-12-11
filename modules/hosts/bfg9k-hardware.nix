_: {
  flake.modules.nixos.bfg9k-hardware =
    {
      lib,
      pkgs,
      modulesPath,
      ...
    }:

    /*
      Configuration for my HP Probook 440 G8 laptop
      Specs:
      CPU           11th Gen i7-1165G7
      GPU           Intel Iris Xe (integrated graphics)
      RAM           8 GB (7.44 GiB)
      SSD           512 GB
    */

    {

      imports = [ (modulesPath + "/installer/scan/not-detected.nix") ];

      boot.initrd.availableKernelModules = [
        "xhci_pci"
        "vmd"
        "nvme"
        "usb_storage"
        "sd_mod"
        "rtsx_pci_sdmmc"
      ];
      boot.initrd.kernelModules = [ ];
      boot.kernelModules = [ "kvm-intel" ];
      boot.extraModulePackages = [ ];

      fileSystems."/" = {
        device = "/dev/disk/by-uuid/9847502b-880d-40d9-af61-402f40f2c744";
        fsType = "ext4";
      };

      fileSystems."/boot" = {
        device = "/dev/disk/by-uuid/A71B-B9DB";
        fsType = "vfat";
        options = [
          "fmask=0077"
          "dmask=0077"
        ];
      };

      fileSystems."/home" = {
        device = "/dev/disk/by-uuid/fb53f1fc-67d9-4a65-a805-791668d1a8d3";
        fsType = "btrfs";
      };

      nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";

      networking.hostName = "bfg9k";

      boot.loader.systemd-boot.enable = true;
      boot.loader.efi.canTouchEfiVariables = true;
      boot.kernelPackages = pkgs.linuxPackages_latest;

      boot.plymouth = {
        enable = true;
      };

      boot.consoleLogLevel = 3;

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

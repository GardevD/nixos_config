# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).
flake-overlays:

{ config, pkgs, inputs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ../nixosModules/common.nix
      ../nixosModules/gnome.nix
      ../nixosModules/impermanence.nix
      ../nixosModules/zram.nix
      ./users
     #inputs.home-manager.nixosModules.default

    ];

  # config for qemu vm from config
  virtualisation.vmVariant = {
    virtualisation = {
      memorySize = 4096;
      cores = 4;
      diskSize = 3 * 1024;
    };
  };

  programs.niri.enable = true;

  boot.binfmt.emulatedSystems = [ "aarch64-linux" ]; # to build rpi5 from g15
/*
  services.ollama = {
    enable = true;
    package = pkgs.ollama-cuda;
    # Optional: pre-load specific models upon system rebuild
    loadModels = [ "phi4-mini:q4_K_M" "qwen2.5:3b" ]; 
  };
*/

  # Seba's sdr
  hardware.rtl-sdr.enable = true;

  # hackrf sdr
  hardware.hackrf.enable = true;

  # nix-ld for dynamic linking
  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      icu
      libX11
      libXext
      libXi
      libXrandr
      libXrender
      libxcb
      libglvnd
      vulkan-loader
      fuse # for appimage
      gmp
      glib
      libxkbcommon
      wayland
      fontconfig.lib
      freetype
      dbus.lib
      alsa-lib
    ];
  };


  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  networking.hostName = "g15"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";
  networking.hosts = {
    # "127.0.0.1" = ["nerdle.12boti.com"]; # needed it for webtech project
  };
  # Enable networking
  networking.networkmanager.enable = true;
  systemd.services.NetworkManager-wait-online.enable = false; 



  # Enable the X11 windowing system.
  services.xserver.enable = true;


  #hyperland
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };
  programs.hyprlock.enable = true;

  environment.sessionVariables = {
    #If your cursor becomes invisible
    WLR_NO_HARDWARE_CURSORS = "1";
    #Hint electron apps to use wayland
    #When I had it on electron apps didn't work
    #NIXOS_OZONE_WL = "1";
  };


  # for wayland to enable screen sharing
  xdg.portal.enable = true;

  # chinese IME
  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";

    fcitx5 = {
      waylandFrontend = true;

      # remove if in the future homemanger is used for this
      ignoreUserConfig = true;

      settings = {
        globalOptions = {
          "Hotkey/TriggerKeys" = {
            "0" = "Super+space";
          };

          Behavior = {
            OverrideXkbOption = false;
            CustomXkbOption = "caps:escape,numpad:mac";
          };
        };

        inputMethod = {
          GroupOrder."0" = "Default";

          "Groups/0" = {
            Name = "Default";
            "Default Layout" = "hu";
            DefaultIM = "keyboard-hu";
          };

          "Groups/0/Items/0".Name = "keyboard-hu";
          "Groups/0/Items/1".Name = "keyboard-dk";
          "Groups/0/Items/2".Name = "pinyin";
        };
      };

      addons = with pkgs; [
        qt6Packages.fcitx5-chinese-addons
        kdePackages.fcitx5-configtool
      ];
    };
  };

  # autostart necessary programs (e.g. IME) if not on GNOME or other desktop manager
  services.xserver.desktopManager.runXdgAutostartIfNone = true;
  /*
  i18n.inputMethod = {
    enable = true;
    type = "ibus";
    ibus = {
      engines = with pkgs.ibus-engines; [
        pinyin
      ];
    };
  };
  */


  # Set your time zone based on location
  #services.automatic-timezoned.enable = true; # automatic-timezoned is buggy ig
  services.tzupdate.enable = true; # sometimes doesn't work up
  services.tzupdate.timer.enable = true;
  time.timeZone = null; # don't override automatic-timezoned

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;


  virtualisation.docker = {
    enable = true;
    enableOnBoot = false;
  };

  nixpkgs.overlays = [
    (
      final: prev: {
        # Your own overlays...
      }
    )
  ] ++ flake-overlays;




  virtualisation.virtualbox.host.enable = true;
  virtualisation.virtualbox.guest.enable = true;
  nixpkgs.config.virtualbox.host.enableExtensionPack = true;
  users.extraGroups.vboxusers.members = [ "user-with-access-to-virtualbox" ];


  # List packages installed in system profile. To search, run:
  # $ nix search wget
  #  vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
  #  wget


  environment.systemPackages = with pkgs; [
      cargo
      /*
      (gnuradio.override {
           extraPackages = with gnuradioPackages; [
               osmosdr
           ];
           extraPythonPackages = with gnuradio.python.pkgs; [
               numpy
           ];
      })
      */
      satdump
      dunst
      eww
      git
      jq # json processor for eww scripts
      kitty
      python3
      scala
      wofi
      rofi
      swww
      #vim
      vivaldi
      waybar
      #waybar workspaces display fix:
      (waybar.overrideAttrs (oldAttrs: {
        mesonFlags = oldAttrs.mesonFlags ++ [ "-Dexperimental=true" ];
      })
  )
    ];

  # for resolving rpi5.local durin ssh
  services.avahi = {
    enable = true;
    nssmdns4 = true;
  };


  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  networking.firewall = {
    enable = true;
    allowedTCPPorts = [ 80 443 8080 8000 6009 25565 18455];
    allowedUDPPortRanges = [
      { from = 4000; to = 4007; }
      { from = 8000; to = 8100; }
    ];

  };

  networking.nat = {
    enable = true;
    internalInterfaces = [ "enp3s0" ];
    externalInterface = "wlp0s20f3";
  };




  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # static ip for PYNQ Z2
  # systemd.network.enable = true;
  # systemd.network.wait-online.enable = false;
  # systemd.network.networks."10-ethernet" = {
  #   matchConfig.Name = "enp3s0"; # Match the ethernet port by name
  #   address = [
  #     "192.168.2.1/24" # Assign the static IP address with subnet mask
  #   ];
  # };

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "23.05"; # Did you read the comment?

}

{ inputs, ... }:
{
  imports = [
    ../../../users/dani
    ../../../users/dani/desktop-pkgs.nix
  ];

  # to do make an option for extra directories in impermanence module
  home-manager.users.dani = {
    imports = [
      ../../../users/dani/homeManagerModules/impermanence.nix
      ../../../users/dani/homeManagerModules/gnome.nix
      ../../../users/dani/homeManagerModules/hyprland.nix
      ../../../users/dani/homeManagerModules/mpv.nix
      ../../../users/dani/homeManagerModules/niri
      # TODO: remove
      #inputs.dms.homeModules.dank-material-shell
    ];

    /*
    # TODO: remove
    programs.dank-material-shell = {
      enable = true;
      #niri.enableSpawn = true;
    };
    */

    home.persistence."/persistence" = {
      directories = [
        "ctf"
        "Documents"
        "Downloads" # TODO: remove
        "Games"
        "Music"
        "obsidian"
        "passwords"
        "Pictures"
        "projects"
        "sdu"
        "Videos"
        "wallpapers"
        ".factorio"
        ".local/lib/vivaldi"
        ".local/share/Anki2"
        ".local/share/Steam"
        ".local/share/Terraria"
        ".local/share/opencode"
        ".local/state/opencode" # not sure if needed
        ".config/Code"
        ".config/discord"
        ".config/vivaldi"
      ];
    };
  };
}

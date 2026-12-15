{pkgs, /*factorio,*/ ...}:
{
  users.users.dani.packages = with pkgs; [
    anki
    discord
    vscodium
    jdk # needed by viper
    (vscode-with-extensions.override {
      vscodeExtensions = with vscode-extensions; [
        vscodevim.vim
      ] ++ pkgs.vscode-utils.extensionsFromVscodeMarketplace [
        {
          name = "viper";
          arch = "linux-x64";
          publisher = "viper-admin";
          version = "5.4.1";
          sha256 = "sha256-nTnbjRM1QoAAC9LnURraGa1Sp8jwQ+YCe3itO2mBhwo=";
        }
      ];
    })
    keepassxc
    matlab
    krita
    opencode
  ];

  programs.steam.enable = true;

  /*
  # factorio
  system.extraDependencies = [
    factorio.factorio-space-age.src
  ];
  */
}

{
  nixConfig = {
    extra-substituters = [
      "https://yueyinqiu.cachix.org"
      "https://niri.cachix.org"
      "https://niri-epireyn.cachix.org"
      "https://deepseek-harness-nix.cachix.org"
    ];
  };

  inputs = {
    import-tree.url = "github:denful/import-tree";

    erthane.url = "github:yueyinqiu/Erthane";
    nixpkgs.follows = "erthane/nixpkgs";
    NixVirt = {
      url = "github:AshleyYakeley/NixVirt/v0.6.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixpkgs-master.url = "github:NixOS/nixpkgs/master";

    home-manager.url = "github:nix-community/home-manager/master";

    niri.url = "github:epireyn/niri-flake";
    
    flatpaks.url = "github:in-a-dil-emma/declarative-flatpak/latest";
    nix-ttf-ms-win11-auto.url = "github:kugland/nix-ttf-ms-win11-auto";
    chinese-fonts-overlay.url = "github:brsvh/chinese-fonts-overlay";
    mindustry-bin.url = "github:yueyinqiu/MindustryBinNix";
    nix-airgap.url = "github:bitbloxhub/nix-airgap";
    sub-nix.url = "github:yueyinqiu/SubNix";
    snavi.url = "github:yueyinqiu/Snavi-Nix";
    home-manager-mihomo-manager.url = "github:MihomoManager/HomeManagerMihomoManager";
    baidunetdisk.url = "github:yueyinqiu/BaidunetdiskNix";
    nixpak.url = "github:nixpak/nixpak";
    nix-pkgs.url = "github:Veng0923/nix-pkgs";
  };

  outputs = inputs: {
    homeConfigurations."yueyinqiu@erthane" =
      let
        system = "x86_64-linux";
      in
      inputs.home-manager.lib.homeManagerConfiguration {
        pkgs = inputs.nixpkgs.legacyPackages.${system};
        extraSpecialArgs = {
          nixpkgs-master = inputs.nixpkgs-master.legacyPackages.${system};
          nixvirt = inputs.NixVirt;
          nur = inputs.nur.legacyPackages.${system}.repos;
          nix-ttf-ms-win11-auto = inputs.nix-ttf-ms-win11-auto.packages.${system};
          chinese-fonts-overlay = inputs.chinese-fonts-overlay.packages.${system};
          mindustry-bin = inputs.mindustry-bin.packages.${system};
          nix-airgap = inputs.nix-airgap.packages.${system};
          niri = inputs.niri.packages.${system};
          baidunetdisk = inputs.baidunetdisk.packages.${system};
          nixpak = inputs.nixpak;
          nix-pkgs = inputs.nix-pkgs.packages.${system};
        };
        modules = [
          inputs.NixVirt.homeModules.default
          inputs.flatpaks.homeModules.default
          inputs.sub-nix.homeManagerModules.sub-nix
          inputs.snavi.homeManagerModules.snavi
          inputs.home-manager-mihomo-manager.homeManagerModules.home-manager-mihomo-manager
          (inputs.import-tree ./src)
        ];
      };

    devShells = inputs.nixpkgs.lib.genAttrs inputs.nixpkgs.lib.systems.flakeExposed (system: {
      default = import ./dev {
        pkgs = inputs.nixpkgs.legacyPackages.${system};
      };
    });
  };
}

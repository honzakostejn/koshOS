{ config, self, ... }: {
  flake.packages.x86_64-linux = {
    doubletake =
      self.inputs.nixpkgs.legacyPackages.x86_64-linux.callPackage
        ../home/gui/packages/doubletake
        { };

    # aarch64 image cross-compiled from x86_64
    image-handkerchief = config.flake.nixosConfigurations.handkerchief.config.system.build.sdImage;
    image-jellyfin-nixos-on-azure =
      config.flake.nixosConfigurations.jellyfin-nixos-on-azure.config.system.build.azureImage;
    image-kosh-vm = config.flake.nixosConfigurations.kosh-vm.config.system.build.azureImage;
  };
}

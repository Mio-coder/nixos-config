{
  config,
  lib,
  ...
}: {
  options.my.vbox = lib.mkEnableOption "Vbox";
  config = lib.mkIf config.my.vbox {
    virtualisation.virtualbox.host.enable = true;
    users.users.mio.extraGroups = ["vboxusers" "disk"];

    # temp fix before https://nixpk.gs/pr-tracker.html?pr=594659
    nixpkgs.overlays = [
      (final: prev: {
        kernelPackagesExtensions =
          prev.kernelPackagesExtensions
          ++ [
            (_: kernelPrev: {
              # The NixOS host module passes `virtualbox`, but some Nixpkgs revisions still expect `virtualboxHardened`.
              virtualbox = let
                args = lib.functionArgs kernelPrev.virtualbox.override;
              in
                if args ? virtualboxHardened && !(args ? virtualbox)
                then
                  lib.makeOverridable ({virtualbox ? final.virtualboxHardened}:
                    kernelPrev.virtualbox.override {virtualboxHardened = virtualbox;}) {}
                else kernelPrev.virtualbox;
            })
          ];
      })
    ];
  };
}

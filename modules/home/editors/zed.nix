{
  config,
  lib,
  pkgs,
  inputs,
  ...
}: {
  config = lib.mkIf config.modules.zed.enable {
    home.packages = [
      inputs.zed.packages.${pkgs.system}.default
    ];
  };
}

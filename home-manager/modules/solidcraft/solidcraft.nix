{ inputs, pkgs, ... }:
{
  home.packages = {
  };

  # imports = [ (inputs.wrappers.lib.getInstallModule { name = "solidcraft";
  #     value = inputs.wrappers.lib.modules.default;
  #   })
  # ];
  #
  # wrappers.solidcraft = { pkgs, ... }: {
  #   enable = true;
  #   package = inputs.solidcraft.packages.${pkgs.stdenv.hostPlatform.system}.default;
  #   env = {
  #     SOLIDCRAFT_FONT_DIRS = "/run/current-system/sw/share/X11/fonts";
  #   };
  # };
}

{ pkgs, ... }:
{
  services.dbus = {
    enable = true;
    implementation = "broker";
    packages = [ pkgs.gcr_3 ];
  };
}

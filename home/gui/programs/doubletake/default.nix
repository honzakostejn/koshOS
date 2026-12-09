{ pkgs, ... }:

let
  package = pkgs.callPackage ../../packages/doubletake { };
in
{
  home.packages = [ package ];

  # The daemon owns the control socket every `doubletake ctl` command talks to;
  # mirroring itself starts on demand when something connects.
  systemd.user.services.doubletake = {
    Unit = {
      Description = "doubletake AirPlay mirroring daemon";
      Documentation = [ "https://github.com/omarroth/doubletake" ];
    };

    Service = {
      ExecStart = "${package}/bin/doubletake -daemonize";
      Restart = "on-failure";
      RestartSec = 5;
    };

    Install.WantedBy = [ "default.target" ];
  };
}

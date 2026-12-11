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
      ExecStart = "${package}/bin/doubletake -daemonize -port-range 60000-60010";
      Restart = "on-failure";
      RestartSec = 5;
    };

    Install.WantedBy = [ "default.target" ];
  };

  # Speaker audio needs a second daemon started with -no-video, which picks a
  # receiver by its audio-only endpoint. Enable it (and the PTP ports + sysctl
  # in flake-modules/hosts/x86_64-linux/framework/networking.nix) when wanted.
  # Talk to it with
  # `doubletake ctl -socket $XDG_RUNTIME_DIR/doubletake-speaker.sock …`.
  #
  # systemd.user.services.doubletake-speaker = {
  #   Unit = {
  #     Description = "doubletake AirPlay speaker daemon";
  #     Documentation = [ "https://github.com/omarroth/doubletake" ];
  #   };
  #
  #   Service = {
  #     ExecStart = "${package}/bin/doubletake -daemonize -no-video -socket %t/doubletake-speaker.sock -port-range 60011-60020";
  #     Restart = "on-failure";
  #     RestartSec = 5;
  #   };
  #
  #   Install.WantedBy = [ "default.target" ];
  # };
}

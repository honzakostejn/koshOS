{
  pkgs,
  ...
}: {
  # enable networking
  networking.networkmanager.enable = true;
  networking.hostName = "kosh-framework";

  # publish the hostname on the local network
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
    settings.publish = {
      disable-publishing = false;
      disable-user-service-publishing = false;
      publish-addresses = true;
      publish-domain = true;
    };
  };

  # enable printing discovery
  services.printing = {
    enable = true;
    drivers = with pkgs; [
      cups-filters
    ];
  };

  networking.firewall = {
    enable = true;
    allowedTCPPorts = [
      8010 # VLC streaming
      8080 # VLC remote playback

      # AirPlay
      7100
      7000
      7001
    ];
    allowedUDPPorts = [
      5353 # mDNS

      # AirPlay
      6000
      6001
      7011

      # AirPlay 2 PTP clock, only for streaming audio straight to a speaker.
      # Uncomment together with the sysctl at the bottom and the speaker unit
      # in home/gui/programs/doubletake.
      # 319
      # 320
    ];

    # KDE Connect ports
    allowedTCPPortRanges = [ { from = 1714; to = 1764; } ];
    allowedUDPPortRanges = [
      { from = 1714; to = 1764; } # KDE Connect

      # doubletake mirroring: receivers answer on these ports, three per stream;
      # keep in step with -port-range in home/gui/programs/doubletake
      { from = 60000; to = 60010; }

      # The speaker daemon, when enabled, uses its own range next to the
      # mirroring one; uncomment together with the PTP ports and sysctl below.
      # { from = 60011; to = 60020; }
    ];
  };

  # Speaker audio: doubletake binds UDP 319/320 for the AirPlay 2 PTP clock
  # when it streams straight to a speaker. A systemd user unit cannot hold
  # CAP_NET_BIND_SERVICE (the spawn fails), so the port boundary moves instead.
  # Uncomment together with the PTP ports above and the speaker unit.
  # boot.kernel.sysctl."net.ipv4.ip_unprivileged_port_start" = 319;
}

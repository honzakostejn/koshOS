{ inputs
, pkgs
, ...
}:
let
  system = pkgs.stdenv.hostPlatform.system;
  opencodePackage = inputs.opencode.packages.${system}.default;
in
{
  home.packages = with pkgs; [
    # so that cli.attention.sound works
    libpulseaudio
    alsa-utils
  ];

  programs.opencode = {
    enable = true;
    package = opencodePackage;
    cli = {
      attention = {
        notifications = false;
        sound = true;
        volume = 1.0;
      };
      theme = {
        name = "tokyonight";
      };
      diffs = {
       wrap = "word";
      };
      session = {
        sidebar = "auto";
        scrollbar = false;
        thinking = "hide";
      };
      animations = true;
    };
    # enableMcpIntegration = true;
    # settings = {
    #   theme = "tokyonight";
    #   agent = {
    #     # http://opencode.ai/docs/agents/#options
    #   };
    #   formatter = {
    #     # http://opencode.ai/docs/formatters/#custom-formatters
    #     nix = {
    #       extensions = [ ".nix" ];
    #       command = [
    #         "${pkgs.nixfmt-rfc-style}/bin/nixfmt"
    #         "$FILE"
    #       ];
    #     };
    #   };
    # };
  };

  # xdg.configFile."opencode" = {
  #   source = ./.;
  #   recursive = true;
  # };
}

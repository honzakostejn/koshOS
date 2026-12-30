{
  ...
}: {
  time.timeZone = "Europe/Prague";

  # select internationalisation properties
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  # configure console keymap
  console.keyMap = "us";

  # dead keys for all toolkits (ghostty#8899)
  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";

    fcitx5 = {
      waylandFrontend = true;

      settings = {
        globalOptions = {
          Behavior = {
            # layout is the only input method
            ActiveByDefault = true;
            ShowInputMethodInformation = false;
            showInputMethodInformationWhenFocusIn = false;
            showFirstInputMethodInformation = false;

            # no tray icon needed
            "DisabledAddons/0" = "notificationitem";
          };

          # avoid Super+Space / Ctrl+Space conflicts
          Hotkey = {
            TriggerKeys = "";
            AltTriggerKeys = "";
            EnumerateGroupForwardKeys = "";
            EnumerateGroupBackwardKeys = "";
          };
        };

        # reuse Hyprland's layout
        inputMethod = {
          "Groups/0" = {
            Name = "Default";
            "Default Layout" = "us";
            DefaultIM = "keyboard-us";
          };
          "Groups/0/Items/0" = {
            Name = "keyboard-us";
            Layout = "";
          };
        };
      };
    };
  };
}

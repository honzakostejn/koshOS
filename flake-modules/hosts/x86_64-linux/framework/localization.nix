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

  # dead keys for every toolkit; GTK 4.20+ no longer composes them itself (ghostty#8899)
  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";

    fcitx5 = {
      waylandFrontend = true;

      settings = {
        globalOptions = {
          Behavior = {
            # the keyboard layout is the only input method, so keep it on
            ActiveByDefault = true;
            ShowInputMethodInformation = false;
            showInputMethodInformationWhenFocusIn = false;
            showFirstInputMethodInformation = false;

            # hide the tray icon; dead-key composition does not need it
            "DisabledAddons/0" = "notificationitem";
          };

          # defaults clash with Super+Space, Ctrl+Space and Piantor's one-shot Shift
          Hotkey = {
            TriggerKeys = "";
            AltTriggerKeys = "";
            EnumerateGroupForwardKeys = "";
            EnumerateGroupBackwardKeys = "";
          };
        };

        # reuse Hyprland's keymap instead of repeating the layout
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
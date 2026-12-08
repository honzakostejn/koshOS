{ inputs, ... }:
{
  imports = [
    inputs.hex.homeManagerModules.default
  ];

  programs.hex = {
    enable = true;
    autostart = true;

    # multilingual model; the language is detected per dictation
    model = "whisper_large_v3_turbo";
    language = "auto";

    # models are too big for the nix store, so the model-loader service
    # (~/.local/share/hex) fetches the selected one at login
    installModel = true;

    settings = {
      # Open the microphone only while a dictation runs.
      release_microphone_while_idle = true;

      # Record from the system default input.
      microphone = null;

      # Skip Bluetooth headset microphones when choosing the input to avoid hands-free profile switching.
      avoid_bluetooth_microphone = true;
    };
  };
}

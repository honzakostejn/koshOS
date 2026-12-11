{
  pkgs,
  ...
}:

let
  codeSpellCheckerCzech = pkgs.vscode-utils.buildVscodeMarketplaceExtension {
    mktplcRef = {
      name = "code-spell-checker-czech";
      publisher = "streetsidesoftware";
      version = "2.0.2";
      hash = "sha256-Jo2i7yAx/3e/vLZeHfhA6K3YaJx7ED9Lfxm3jEIAx5Y=";
    };

    meta = {
      changelog = "https://marketplace.visualstudio.com/items/streetsidesoftware.code-spell-checker-czech/changelog";
      description = "Czech dictionary extension for the Code Spell Checker";
      downloadPage = "https://marketplace.visualstudio.com/items?itemName=streetsidesoftware.code-spell-checker-czech";
      license = pkgs.lib.licenses.gpl3Plus;
    };
  };
in
{
  programs.vscode = {
    enable = true;
    profiles.default = {
      extensions = with pkgs.vscode-extensions; [
        yzhang.markdown-all-in-one
        esbenp.prettier-vscode
        jnoortheen.nix-ide
        streetsidesoftware.code-spell-checker

        github.copilot
        github.copilot-chat
      ] ++ [
        codeSpellCheckerCzech
      ];

      userSettings = {
        "diffEditor.renderSideBySide" = true;
        "diffEditor.ignoreTrimWhitespace" = false;

        "github.copilot.nextEditSuggestions.enabled" = true;
        "github.copilot.enable" = {
          "*" = true;
          "plaintext" = true;
          "markdown" = true;
          "scminput" = false;
        };

        "security.workspace.trust.untrustedFiles" = "open";

        # the czech dictionary ships in its own extension; both languages
        # are checked at once
        "cSpell.language" = "en,cs";

        "chat.viewSessions.orientation" = "stacked";
        "workbench.editor.empty.hint" = "hidden";
        "editor.largeFileOptimizations" = false;

        "[markdown]" = {
          "diffEditor.ignoreTrimWhitespace" = false;
        };

        "claudeCode.preferredLocation" = "panel";
      };
    };
  };

  home.packages = with pkgs; [
    nixpkgs-fmt
  ];
}

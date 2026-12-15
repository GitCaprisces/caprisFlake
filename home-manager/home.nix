{ config, pkgs, ... }:

{
  # Home Manager needs a bit of information about you and the
  # paths it should manage.
  home.username = "capris";
  home.homeDirectory = "/home/capris";

  programs.git = {
    enable = true;
    settings = {
      user.name = "GitCaprisces";
      user.email = "capris.mail@keemail.me";
      alias = {
        co = "checkout";
        br = "branch";
        st = "status";
        lg = "log --graph --decorate --oneline";
      };
    };
  };

  programs.helix = {
    enable = true;
    defaultEditor = true;

    settings = {
      theme = "meliora";
      editor = {
        line-number = "relative";
        auto-pairs = true;
        # auto-indent = false;
        cursorline = true;
        color-modes = true;
        cursor-shape = {
          insert = "bar";
          normal = "block";
          select = "underline";
        };
        indent-guides.render = true;

        statusline = {
          left = [ "mode" "spinner" "file-name" "read-only-indicator" "file-modification-indicator" "version-control" ];
        };
        lsp = {
          display-messages = true;
          display-inlay-hints = true;
        };
        file-picker = {
          max-depth = 3;
        };
      };
      keys.normal = {
        "C-k" = ":sh wezterm cli split-pane --right --percent 40 -- joshuto";
      };
    };

    languages = {
      language = [
        {
          name = "nix";
          auto-format = true;
          formatter.command = "${pkgs.nixpkgs-fmt}/bin/nixpkgs-fmt";
          language-servers = [ "nixd" ];
        }
        {
          name = "c";
          auto-format = true;
          formatter.command = "${pkgs.clang}/bin/clang";
        }
        {
          name = "rust";
          auto-format = true;
        }
      ];
    };
  };

  home.sessionVariables = {
    EDITOR = "hx";
    VISUAL = "hx";
    SUDO_EDITOR = "hx";
  };
  # This value determines the Home Manager release that your
  # configuration is compatible with. This helps avoid breakage
  # when a new Home Manager release introduces backwards
  # incompatible changes.
  #
  # You can update Home Manager without changing this value. See
  # the Home Manager release notes for a list of state version
  # changes in each release.
  home.stateVersion = "25.05";

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}

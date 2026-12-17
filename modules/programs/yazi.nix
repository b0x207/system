{ self, ... }: {
  flake.homeModules.yazi = { pkgs, ... }: {
    programs.yazi = {
      enable = true;
      enableZshIntegration = true;
      enableBashIntegration = true;
      enableNushellIntegration = true;

      extraPackages = with pkgs; [
        glow
        ouch
        wl-clipboard
        imagemagick
        ffmpeg-full
        jq
        poppler
        ripgrep
        resvg

        # For office documents
        libreoffice
        poppler-utils
      ];

      keymap = {
        mgr.prepend_keymap = [
          {
            on = "U";
            run = "shell -- ya emit download %S";
            desc = "Download selected files to cache";
          }
        ];
      };

      plugins = {
        git = {
          package = pkgs.yaziPlugins.git;
          setup = true;
          settings = {
            # Not sure why... just following the docs here.
            # TODO: figure out why
            order = 1500;
          };
        };

        office.package = pkgs.yaziPlugins.office;
      };

      vfs = {
        sftp.faesten = {
          host = "faesten";
          port = 22;
          type = "sftp";
          user = "files";
          key_file = "~/.ssh/id_ed25519";
        };
      };

      settings = {
        mgr = {
          show_hidden = true;
        };

        plugin = {
          prepend_preloaders = [
            {
              mime = "application/openxmlformats-officedocument.*";
              run = "office";
            }
            {
              mime = "application/oasis.opendocument.*";
              run = "office";
            }
            {
              mime = "application/ms-*";
              run = "office";
            }
            {
              mime = "application/msword";
              run = "office";
            }
            {
              url = "*.docx";
              run = "office";
            }
          ];

          prepend_previewers = [
            {
              mime = "application/openxmlformats-officedocument.*";
              run = "office";
            }
            {
              mime = "application/oasis.opendocument.*";
              run = "office";
            }
            {
              mime = "application/ms-*";
              run = "office";
            }
            {
              mime = "application/msword";
              run = "office";
            }
            {
              url = "*.docx";
              run = "office";
            }
          ];
        };
      };

      theme =
        let
          hex = color: "#${color}";
          theme = self.themes.gruvbox.dark;
        in
        {
          mgr = {
            cwd = {
              fg = hex theme.green;
              dim = true;
            };
          };

          status = {
            progress_label = {
              bold = true;
            };
            progress_normal = {
              fg = hex theme.green;
              bg = hex theme.gray;
            };
            progress_error = {
              fg = hex theme.yellow;
              bg = hex theme.red;
            };
          };

          mode = {
            normal_main = {
              fg = hex theme.fg;
              bg = hex theme.muted-blue;
            };
          };
        };
    };
  };
}

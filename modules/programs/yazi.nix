{ ... }: {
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
    };
  };
}

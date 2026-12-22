{ ... }: {
  flake.homeModules.agent = { pkgs, ... }: {
    programs.pi-coding-agent = {
      enable = true;
      extraPackages = with pkgs; [
        nodejs
        ketch
      ];

      settings = {
        compaction = {
          enabled = true;
          keepRecentTokens = 20000;
          reserveTokens = 16384;
        };
        defaultModel = "qwen4";
        defaultProvider = "faesten";
        defaultThinkingLevel = "high";
        enabledModels = [
          "qwen4"
          "Qwen 3.8 27B"
          "Flint"
        ];
        packages = [
          "npm:pi-ketch"
          "npm:@gotgenes/pi-permission-system"
          "npm:@henryqw/pi-ask-question"
          "npm:pi-subagents"
        ];
        retry = {
          enabled = true;
          maxRetries = 3;
        };
        theme = "dark";

        # prefill/queue can exceed the 5-minute default HTTP idle timeout
        httpIdleTimeoutMs = 0;

        subagents = {
          defaultProvider = "llama.cpp";
          defaultModel = "qwen4";

          agentOverrides = {
            scout = {
              model = "faesten/qwen4";
              thinking = "low";
            };
            worker = {
              model = "faesten/qwen4";
            };
            reviewer = {
              model = "faesten/qwen4";
            };
            oracle = {
              model = "faesten/qwen4";
              thinking = "high";
            };
          };

          # Restrict model selection to avoid problems with model unloading
          modelScope = {
            enforce = true;
            strict = true;
            allow = [
              "llama.cpp/qwen4"
              "faesten/qwen4"
              "inherit"
            ];
          };
        };
      };

      models.providers = {
        "faesten" = {
          api = "openai-completions";
          baseUrl = "http://faesten:8081/v1";
          apiKey = "local";

          models = [
            {
              id = "qwen4";
              reasoning = true;
              compat = {
                thinkingFormat = "chat-template";
                chatTemplateKwargs = {
                  enable_thinking = {
                    "$var" = "thinking.enabled";
                    omitWhenOff = true;
                  };
                };
              };
              thinkingLevelMap = {
                off = null;
                minimal = null;
                low = "low";
                medium = "medium";
                high = "high";
                xhigh = "high";
              };
            }
            {
              id = "Qwen 3.8 27B";
              reasoning = true;
              compat.thinkingFormat = "qwen-chat-template";
            }
            {
              id = "Flint";
              reasoning = true;
            }
          ];
        };
      };
    };

    home.file.".pi/agent/extensions/pi-permission-system/config.json" = {
      text = ''
        {
          "permission": {
            "*": "allow",
            "path": {
              "*": "allow",
              "*.env": "deny",
              "*.env.*": "deny",
              "*.env.example": "allow"
            },
            "bash": {
              "*": "ask",
              "rm -rf *": "deny",
              "sudo *": "ask"
            },
            "external_directory": "ask"
          }
        }
      '';
      force = true;
    };

    home.file.".pi/agent/extensions/subagent/config.json".text = builtins.toJSON {
      timeoutMs = 7200000;
      parallel = {
        maxTasks = 4;
        concurrency = 2;
      };
      globalConcurrencyLimit = 2;
      maxActiveAsyncRunsPerSession = 2;
      fleetView = true;
      fleetViewPlacement = "belowEditor";
    };
  };
}

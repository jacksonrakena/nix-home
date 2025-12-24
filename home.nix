{ config, pkgs, ... }:

{
  # Home Manager needs a bit of information about you and the
  # paths it should manage.
  home.username = "jackson";
  home.homeDirectory = "/home/jackson";

  home.packages = [
    pkgs.htop
    pkgs.delta
    pkgs.neovim
  ];

  programs.zsh = {
    enable = true;
    enableCompletion = false; 
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true; 
    plugins = [
      {
        name = "zsh-autocomplete"; 
        src = pkgs.fetchFromGitHub {
          owner = "marlonrichert";
          repo = "zsh-autocomplete";
          rev = "bbba73ebdc7c01323e09d4d518e51e2d6847ccc2";
          sha256 = "sha256-998rYEyYD67XleSDbqvnQptRrGuG2N2AgFvTpFWvoV8=";
        };
      }
    ];
    initContent = ''
      eval "$(starship init zsh)"
      zstyle ':autocomplete:*' add-semicolon no
	bindkey              '^I' menu-select
	bindkey "$terminfo[kcbt]" menu-select
	bindkey -M menuselect              '^I'         menu-complete
	bindkey -M menuselect "$terminfo[kcbt]" reverse-menu-complete
	export XDG_CONFIG_HOME="$HOME/.config"
	export VISUAL=nvim
	export EDITOR="$VISUAL"
    '';
  };

  programs.starship = {
    enable = true;
    settings = {
      format = "$time $username$hostname:$directory $git_branch$character";
      
      # The commented out "work_format" can be kept as a comment or a variable
      # scan_timeout = 10; # Example of other settings

      line_break.disabled = true;

      time = {
        disabled = false;
        time_format = "%I:%M %p";
        format = "[$time]($style)";
      };

      username = {
        show_always = true;
        style_user = "green";
        format = "[$user]($style)";
      };

      hostname = {
        ssh_only = false;
        style = "green";
        format = "[@$hostname]($style)";
      };

      directory = {
        truncate_to_repo = false;
        format = "[$path]($style)[$read_only]($read_only_style)";
      };

      git_branch = {
        symbol = "";
        format = "[$branch(:$remote_branch)]($style)";
      };

      character = {
        success_symbol = "[ ](os)";
        error_symbol = "[ ](bold red)";
      };
    };
  };

  programs.git = {
    enable = true;
    settings = {
      user.name = "Jackson Rakena";
      user.email = "jackson@rakena.com.au";
    };
  };

  programs.lazygit = {
    enable = true;
    settings = {
      git = {
        pagers = [
          {
            pager = "delta --paging=never --light";
            colorArg = "always";
          }
        ];
      };
    };
  };

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    matchBlocks = {
      "*" = {
        identityFile = "~/.ssh/id_ed25519";
      };
    };
  };


  # This value determines the Home Manager release that your
  # configuration is compatible with. This helps avoid breakage
  # when a new Home Manager release introduces backwards
  # incompatible changes.
  #
  # You can update Home Manager without changing this value. See
  # the Home Manager release notes for a list of state version
  # changes in each release.
  home.stateVersion = "25.11";

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}

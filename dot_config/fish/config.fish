\source /usr/share/cachyos-fish-config/cachyos-config.fish

# overwrite greeting
# potentially disabling fastfetch
#function fish_greeting
#    # smth smth
#end

abbr -a cat 'bat'
abbr -a gst 'git status'
abbr -a ga 'git add'
abbr -a gcam 'git commit -a -m'
abbr -a gp 'git push'
abbr -a gl 'git pull'
abbr -a gco 'git checkout'
abbr -a gcob 'git checkout -b'
abbr -a cp 'cpz'
abbr -a rm 'rmz'
abbr -a sed 'sd'
abbr -a src 'source ~/.config/fish/config.fish'

starship init fish | source

set -gx KAGGLE_USERNAME (secret-tool lookup service kaggle type username)
set -gx KAGGLE_API_KEY (secret-tool lookup service kaggle type api_key)

set -gx GITHUB_PERSONAL_ACCESS_TOKEN (secret-tool lookup service github type pat)
set -gx GITHUB_CERT (gh auth token)
set -gx HOMEASSISTANT_TOKEN (secret-tool lookup service homeassistant type token)
set -gx SIGNOZ_API_KEY (secret-tool lookup service signoz type api_key)

set -Ux GPG_TTY (tty)

set -gx DOTNET_ROOT $HOME/.dotnet
set -gx SSH_AUTH_SOCK "$XDG_RUNTIME_DIR/ssh-agent.socket"


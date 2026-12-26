if status is-interactive
    # Starship custom prompt
    starship init fish | source

    # Direnv + Zoxide
    command -v direnv &>/dev/null && direnv hook fish | source
    command -v zoxide &>/dev/null && zoxide init fish --cmd cd | source

    # Better ls
    alias ls='eza --icons --group-directories-first -1'
    alias rm='trash-put'
    alias getaudio='yt-dlp -x --audio-format mp3 --no-playlist --embed-thumbnail --cookies-from-browser "firefox:$HOME/.config/zen/fiee3rci.Default (release)"'
    alias ssh="TERM=xterm-256color command ssh"
    alias ds="dsh web --no-open"

    # Abbrs
    abbr gd 'git diff'
    abbr ga 'git add .'
    abbr gc 'git commit -am'
    abbr gl 'git log'
    abbr gs 'git status'
    abbr gst 'git stash'
    abbr gsp 'git stash pop'
    abbr gp 'git push'
    abbr gpl 'git pull'
    abbr gsw 'git switch'
    abbr gsm 'git switch main'
    abbr gb 'git branch'
    abbr gbd 'git branch -d'
    abbr gco 'git checkout'
    abbr gsh 'git show'

    abbr l ls
    abbr ll 'ls -l'
    abbr la 'ls -a'
    abbr lla 'ls -la'

    # Caelestia terminal colours belong to the Hyprland session.
    if string match -qir '(^|:)hyprland(:|$)' -- "$XDG_CURRENT_DESKTOP"
        cat ~/.local/state/caelestia/sequences.txt 2>/dev/null
    end

    # For jumping between prompts in foot terminal
    function mark_prompt_start --on-event fish_prompt
        echo -en "\e]133;A\e\\"
    end

    # Custom fish config
    source ~/.config/caelestia/user-config.fish 2>/dev/null
end


# Added by Antigravity CLI installer
set -gx PATH "/home/caster/.local/bin" $PATH

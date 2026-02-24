function ls --wraps=eza
    eza --icons --git --group-directories-first --time-style=relative $argv
end

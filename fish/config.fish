if status is-interactive
    # Commands to run in interactive sessions can go here
end

zoxide init fish --cmd cd | source
nvm use latest

# opencode
fish_add_path /home/sam/.opencode/bin

# bun
set --export BUN_INSTALL "$HOME/.bun"
set --export PATH $BUN_INSTALL/bin $PATH

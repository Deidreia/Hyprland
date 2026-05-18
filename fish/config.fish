source /usr/share/cachyos-fish-config/cachyos-config.fish

# Add an ssh key from cli: `ssh-add`

# overwrite greeting
# potentially disabling fastfetch
#function fish_greeting
#    # smth smth
#end


# SSH Agent
fish_ssh_agent

ssh-add ~/.ssh/git
ssh-add ~/.ssh/agora

function cu --description "Update dotfiles and set the day updated"
    # Only run if the shell is interactive to avoid automation from stalling
    if status --is-interactive
        # Claim today first so other shells starting now skip the update
        set --universal __last_chezmoi_update (date +%Y%j)
        flock -n /tmp/chezmoi-update.lock chezmoi update --apply
        or echo "cu: chezmoi update already running or failed" >&2
    end
end

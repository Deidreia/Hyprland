
# If .venv does not exist, create it. Otherwise, activate or deactivate on command.
function venv
  # If ./.venv doesn't exist, create it
  if not test -d ./.venv/
    echo .venv does not exist, creating it
    command python3 -m venv .venv
    echo done
  end

  # Leave venv mode
  if set -q VIRTUAL_ENV
    deactivate

  # Enter venv movde
  else
    source ./.venv/bin/activate.fish
  end

end

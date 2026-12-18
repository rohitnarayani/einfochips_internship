
#!/bin/bash

# Check whether script is running as root
if [[ "$EUID" -ne 0 ]]; then
    echo "Error: Must be run as root" >&2
    exit 1
fi

# Check command-line argument
if [[ "$#" -gt 1 ]] || [[ "${1:-}" != "" && "$1" != "--apply" ]]; then
    echo "Usage: sudo bash $0 [--apply]" >&2
    exit 1
fi

# Enable actual account locking only with --apply
apply_mode=false
if [[ "${1:-}" == "--apply" ]]; then
    apply_mode=true
fi

# Get minimum UID for normal users
uid_min=$(awk '$1 == "UID_MIN" {print $2; exit}' /etc/login.defs)

if [[ ! "$uid_min" =~ ^[0-9]+$ ]]; then
    echo "Error: Unable to determine minimum user ID" >&2
    exit 1
fi

# Get current time and inactivity limit
now=$(date +%s)
limit=$((30 * 24 * 60 * 60))

candidate_count=0
locked_count=0

echo "Checking user accounts inactive for more than 30 days..."
echo

# Read all local and directory-service user accounts
while IFS=: read -r username password uid gid gecos home shell
do
    # Ignore invalid UIDs and system accounts
    [[ "$uid" =~ ^[0-9]+$ ]] || continue
    (( uid >= uid_min )) || continue

    # Ignore accounts without a normal login shell
    case "$shell" in
        */nologin|*/false)
            continue
            ;;
    esac

    # Skip accounts with an active login session
    if who | awk '{print $1}' | grep -Fxq -- "$username"; then
        echo "Skipping active user: $username"
        continue
    fi

    # Get the most recent recorded login from wtmp
    last_login=$(
        LC_TIME=C last -F -w -n 1 "$username" 2>/dev/null |
        awk -v user="$username" '
            $1 == user {
                for (i = 4; i <= NF; i++) {
                    if ($i ~ /^[0-9]{2}:[0-9]{2}:[0-9]{2}$/) {
                        printf "%s %s %s %s %s\n",
                            $(i-3), $(i-2), $(i-1), $i, $(i+1)
                        exit
                    }
                }
            }
        '
    )

    # Ignore accounts with no recorded login
    if [[ -z "$last_login" ]]; then
        echo "Skipping user with no recorded login: $username"
        continue
    fi

    # Convert login date into Unix timestamp
    last_epoch=$(date -d "$last_login" +%s 2>/dev/null)

    if [[ ! "$last_epoch" =~ ^[0-9]+$ ]]; then
        echo "Warning: Could not read login date for $username" >&2
        continue
    fi

    # Calculate inactivity
    inactive_seconds=$((now - last_epoch))

    if (( inactive_seconds >= limit )); then
        ((candidate_count++))

        if [[ "$apply_mode" == true ]]; then
            if usermod -L "$username"; then
                echo "Locked account: $username"
                ((locked_count++))
            else
                echo "Error: Could not lock account: $username" >&2
            fi
        else
            echo "Candidate for locking: $username"
        fi
    fi

done < <(getent passwd)

echo

if (( candidate_count == 0 )); then
    echo "No accounts to lock"
elif [[ "$apply_mode" == true ]]; then
    echo "Total accounts locked: $locked_count"
else
    echo "Total candidate accounts: $candidate_count"
    echo "Dry run only. No accounts were locked."
    echo "Run with --apply to lock these accounts."
fi


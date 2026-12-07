
#!/bin/bash

FILE="/etc/hosts"

while read -r ip hostname rest; do
    [[ -z "$ip" || "$ip" == \#* ]] && continue

    if [[ "$ip" =~ ^([0-9]{1,3}\.){3}[0-9]{1,3}$ ]]; then
        valid=true

        IFS='.' read -ra octets <<< "$ip"

        for octet in "${octets[@]}"; do
            if (( octet > 255 )); then
                valid=false
            fi
        done

        if [ "$valid" = true ]; then
            echo "$ip - VALID"
        else
            echo "$ip - INVALID"
        fi
    else
        echo "$ip - INVALID"
    fi

done < "$FILE"

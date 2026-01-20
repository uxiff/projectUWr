#!/bin/bash
declare -A files

for f in files/*; do
    hash=$(md5sum "$f" | cut -d' ' -f1)
    files["$hash"]+="$f"$'\n'
done

for hash in "${!files[@]}"; do
    if [ "$(echo "${files[$hash]}" | wc -l)" -gt 1 ]; then
        echo "Duplikaty:"
        echo "${files[$hash]}"
        while read -r file; do
            read -p "Czy usunąć plik $file? [t/N] " ans
            if [[ "$ans" == "t" || "$ans" == "T" ]]; then
                rm "$file"
            fi
        done <<< "${files[$hash]}"
    fi
done

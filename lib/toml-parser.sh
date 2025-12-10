#!/usr/bin/env bash

# Might be better to use a more robust parser like toml-cli
toml_get() {
    local file="$1"
    local key="$2"
    
    if [[ ! -f "$file" ]]; then
        return 1
    fi
    
    awk -F' = ' -v key="$key" '
        /^[[:space:]]*#/ { next }
        /^[[:space:]]*$/ { next }
        $1 ~ "^[[:space:]]*" key "[[:space:]]*$" {
            value = $2
            gsub(/^[[:space:]]+|[[:space:]]+$/, "", value)
            if (value ~ /^".*"$/) {
                gsub(/^"|"$/, "", value)
            }
            print value
            exit
        }
    ' "$file"
}

toml_set() {
    local file="$1"
    local key="$2"
    local value="$3"
    
    if [[ ! -f "$file" ]]; then
        touch "$file"
    fi
    
    local escaped_key
    escaped_key=$(printf '%s\n' "$key" | sed 's/[[\.*^$/]/\\&/g')
    
    if grep -q "^[[:space:]]*${escaped_key}[[:space:]]*=" "$file"; then
        local temp_file="${file}.tmp"
        awk -F' = ' -v key="$key" -v value="$value" '
            /^[[:space:]]*#/ { print; next }
            /^[[:space:]]*$/ { print; next }
            $1 ~ "^[[:space:]]*" key "[[:space:]]*$" {
                print key " = \"" value "\""
                next
            }
            { print }
        ' "$file" > "$temp_file"
        mv "$temp_file" "$file"
    else
        echo "${key} = \"${value}\"" >> "$file"
    fi
}

toml_list() {
    local file="$1"
    
    if [[ ! -f "$file" ]]; then
        return 1
    fi
    
    awk -F' = ' '
        /^[[:space:]]*#/ { next }
        /^[[:space:]]*$/ { next }
        /=/ {
            key = $1
            value = $2
            gsub(/^[[:space:]]+|[[:space:]]+$/, "", key)
            gsub(/^[[:space:]]+|[[:space:]]+$/, "", value)
            if (value ~ /^".*"$/) {
                gsub(/^"|"$/, "", value)
            }
            print key "=" value
        }
    ' "$file"
}

toml_has_key() {
    local file="$1"
    local key="$2"
    
    if [[ ! -f "$file" ]]; then
        return 1
    fi
    
    grep -q "^[[:space:]]*${key}[[:space:]]*=" "$file"
}

#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"  # Inventory lives beside this script.
dir=${1:?expected an absolute directory containing the original installers}
[[ $dir == /* && -d $dir ]]
while read -r digest bytes url; do
  name=${url##*/}
  file=$dir/$name
  if [[ ! -f $file || -L $file || $(wc -c < "$file") -ne $bytes ]]; then
    echo "Missing or wrong size: $name" >&2
    exit 1
  fi
  printf '%s  %s\n' "$digest" "$file" | sha256sum --check --status || {
    echo "Wrong SHA-256: $name" >&2
    exit 1
  }
  printf '%s\t%s\tsha256:%s\n' "$name" "$bytes" "$digest"
done < libreoffice-26.2.4.2.txt

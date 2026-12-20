#!/bin/bash
# command: extract_list.sh list.txt source_dir target_dir
# short, no error reporting

list=$1; src=$2; dst=$3
mkdir -p "$dst"

while read -r id; do
  # skip empty lines
  [ -z "$id" ] && continue
  # copy matches w/ name starting with ID; -maxdepth 1 = no subfolders, {} = each match
  find "$src" -maxdepth 1 -name "${id}*" -exec cp {} "$dst" \;
done < "$list"

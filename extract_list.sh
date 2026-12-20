#!/bin/bash
# copy every file in source_dir whose name starts with an ID from list.txt into dest_dir
# same as pull_seq.sh w/ reporting
# command: extract_list.sh list.txt source_dir dest_dir

list=$1; src=$2; dst=$3

echo "ID list: $list"
echo "source: $src"
echo "destination: $dst"
mkdir -p "$dst"

# counters for the summary
total=0; found=0; missing=0; errors=0

# one ID per line
while read -r id; do
  # skip empty lines
  [ -z "$id" ] && continue
  # count all IDs
  total=$((total+1))

  # search for files w/ this ID only the folder itself, not subfolders
  match=$(find "$src" -maxdepth 1 -name "${id}*" -print -quit)
  # nothing found, ID missing
  if [ -z "$match" ]; then
    echo "MISSING: $id ❌"
    missing=$((missing+1))
    continue
  fi

  # copy all files starting with this ID
  # if find "$src" -maxdepth 1 -name "${id}*" -exec cp {} "$dst" \; ; then
  # -exec cp {} "$dst" \; = run cp once per matching file, {} stands for the file name
  if find "$src" -maxdepth 1 -name "${id}*" -exec cp {} "$dst" + ; then
    echo "copied: $id ✅"
    found=$((found+1))
  else
    echo "ERROR copying: $id ❌"
    errors=$((errors+1))
  fi
done < "$list"

echo "total IDs: $total"
echo "transferred: $found ✅"
echo "missing: $missing"
echo "errors: $errors"

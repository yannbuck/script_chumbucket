#!/bin/bash
# rename .FNA files to ID_NAME.FNA w/ two column table
# command: bash rename_fna.sh names.tsv fna_dir

# $1 = the id/name table, $2 = folder with the .FNA files
table=$1; dir=$2
echo "table: $table"
echo "folder: $dir"

# split table on tabs into id and name
while IFS=$'\t' read -r id name; do
    # skip lines missing either the id or the name
    [ -z "$id" ] || [ -z "$name" ] && continue

    # current and new file name, inside the given folder
    old="${dir}/${id}.FNA"
    new="${dir}/${id}_${name}.FNA"

    # rename only if the file exists; -- = end of options, in case a name starts with -
    if [ -f "$old" ]; then
        mv -- "$old" "$new"
        echo "$old -> $new ✅"
    else
        echo "NOT FOUND: $old ❌"
    fi
done < "$table" 

#!/bin/bash

# Verify that the files contain the new file content:
file1=$project_root/systemd_unit_files/services/$unit/$unit.service.d/override.conf
file2=/etc/systemd/system/$unit.service.d/override.conf
file3=$project_root/systemd_unit_files/services/$unit/$unit.service
file4=/etc/systemd/system/$unit.service
file5=$project_root/systemd_unit_files/services/$unit/$unit.timer
file6=/etc/systemd/system/$unit.timer
file7=$project_root/systemd_unit_files/services/$unit/exec/$unit.sh
file8=$EXEC_FILEPATH

file_index=0
file_list_len=8

while [ $file_index -lt $file_list_len ]; do
     ((file_index++))
     file_a=$(eval echo "\$file$((file_index))")
     ((file_index++))
     file_b=$(eval echo "\$file$((file_index))")

    if cmp -s $(eval echo "\$file${file_a}") $(eval echo "\$file${file_b}"); then
        echo "file diff: false"
        echo "files: '$file_a' and '$file_b' diff"
    else
        diff_output=$(diff -u "$file_a" "$file_b")
        echo "file diff: true"
        echo "files: '$file_a' and '$file_b'"
        echo "diff_output: $diff_output"
    fi
done
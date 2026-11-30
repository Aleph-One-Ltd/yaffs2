#!/bin/bash
#
#
# source this file to set up the values for:
#
# mount_point
# mount_point_is_valid
# valid_mount_point_string
#


source mount_points_generic_list.sh
#valid_mount_points=("yflash2" "M18-1" "nor" "nand" "nand_enc")

mount_point="not_defined"

[ -z $1 ] || mount_point="$1"


mount_point_is_valid=0
for item in "${valid_mount_points[@]}"; do
	if [[ "${mount_point}" == "${item}" ]];
	then
		mount_point_is_valid=1
	fi
#    echo "Try \"${item}\" ${mount_point_is_valid}"
done

valid_mount_point_string=""
for item in "${valid_mount_points[@]}"; do
	valid_mount_point_string="${valid_mount_point_string} ${item}"
done

echo "mount_point: \"${mount_point}\""
echo "mount_point_is_valid: \"${mount_point_is_valid}\""
echo "valid_mount_point_string: \"${valid_mount_point_string}\""

#!/bin/bash
#
# A generic initialiser that takes the mount point as a parameter.
#
# The parameter must be one of the accepted list of mount points.
#
# Run this to initialise the file system for the test runs.

# Check the mount point is valid

source mount_points_generic.sh


if [[ "${mount_point_is_valid}" == "1" ]]
then
   rm seed-${mount_point}-*
   rm emfile-${mount_point}-*
   ./yaffs_test  -u -i ${mount_point}
else
   echo "Require a valid mount point as an argument"
   echo "- one of: ${valid_mount_point_string}"
   exit 1
fi


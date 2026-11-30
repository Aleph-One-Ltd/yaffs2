#!/bin/bash
#
# A Generic test runner that takes the mount point as a parameter.
#
# The first parameter must be one of the accepted list of mount points.
# Optional second parameter is the number of iterations.
#
# Run the initialiser first.

# Check the mount point is valid

mount_point="not_defined"

source mount_points_generic.sh


# Set the iteration count.
iterations=100000

[ -z $2 ]  || iterations=$2

if [[ "${mount_point_is_valid}" == "1" ]]
then

    rm -f iteration-max-*
    touch iteration-max-$iterations

    echo " Running $iterations iterations"
    sleep 2

    for ((i=0; i < $iterations; i++))
    do

       seed=$RANDOM
       j=$(( $i % 10 ))

       rm -f log-${mount_point}-*$j
       rm -f seed-${mount_point}-*$j
       echo $seed>seed-${mount_point}-for-run-$i

       rm -f emfile-${mount_point}-*$j

       cp emfile-${mount_point} emfile-${mount_point}-$j

       echo "#########"
       echo "#########"
       echo "######### Mount point: ${mount_point}"
       echo "######### Run $i of $iterations with seed $seed"
       echo "#########"
       ./yaffs_test -u -f -p -s$seed -t 0 ${mount_point} >log-${mount_point}-$i
    done
else
   echo "Require a valid mount point as an argument and an optional iteration count"
   echo "Valid mount points are one of: ${valid_mount_point_string}"
   exit 1
fi

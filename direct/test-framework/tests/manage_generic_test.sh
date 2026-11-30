#! /bin/bash
#
#  Manage a generic test.
#
# Needs the following arguments:
#  - mount_point
#  - dir_id  (optional)
#  - iterations (optional)


source mount_points_generic.sh


if [[ "${mount_point_is_valid}" == "1" ]]
then

    dir_id=-none
    [ -z $2 ] || dir_id=$2

    iterations=100000

    [ -z $3 ]  || iterations=$3

    STARTDIR=`pwd`
    RUNDIR=`pwd`/tmp/${mount_point}-$dir_id
    mkdir $RUNDIR
    cd $RUNDIR
    cp $STARTDIR/*sh .
    ln -s $STARTDIR/yaffs_test yaffs_test

    ./init_fw_update_test_generic.sh ${mount_point}
    time ./run_fw_update_test_generic.sh ${mount_point} $iterations


    echo "!!!!!!!!!!!"
    echo "Tests done"
    while true
    do
        sleep 10000
    done

else
   echo "Require a valid mount point as an argument"
   echo "- one of: ${valid_mount_point_string}"
   exit 1
fi

#! /bin/bash
#set -x

source mount_points_generic_list.sh
mount_point_count="${#valid_mount_points[@]}"
instances_div=$((${mount_point_count} + 1))

#echo "instances_div $(instances_div}"

iterations=100000

n_procs=$(nproc)
instances=$((n_procs / ${instances_div}))

[ -z $1 ]  || iterations=$1
[ -z $2 ]  || instances=$2

echo "Launching $instances instances each of $iterations iterations"

LAUNCHDIR=`pwd`
RUNDIR=`pwd`/tmp
mkdir $RUNDIR

# Check if RUNDIR is mounted, if not, mount as tmpfs
# because we don't want to hammer the disk.
if [ -z "$(mount | grep $RUNDIR)" ]; then
sudo mount -t tmpfs -osize=15G none $RUNDIR
sudo chmod a+wr $RUNDIR
fi


for instance in $(seq ${instances})
do
  for mount_point in "${valid_mount_points[@]}"; do
     echo "Starting ${mount_point} ${instance} ${iterations}"
     xterm  -e "$LAUNCHDIR/manage_generic_test.sh ${mount_point} ${instance} ${iterations}" &
  done
done

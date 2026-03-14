#!/bin/sh

cd "$(dirname "$(readlink -f "$0")")"

MNNAME=${1:-"micronation"}

mkdir -p $MNNAME

# unshare \
# 	--user=./namespaces/user \
# 	--cgroup=./namespaces/cgroup \
# 	-funmip \
# 	--map-user 1000 \
# 	whoami

bwrap \
	--unshare-all --share-net \
	--bind ./rootfs / \
	--hostname $MNNAME \
	--ro-bind /usr /usr \
	--ro-bind /lib /lib \
	--ro-bind /lib64 /lib64 \
	--ro-bind /bin /bin \
	/bin/bash
#!/bin/sh

cd "$(dirname "$(readlink -f "$0")")"

MNNAME=${1:-"micronation"}

bwrap \
	--unshare-all --share-net \
	--bind ./rootfs / \
	--hostname $MNNAME \
	--ro-bind /usr /usr \
	--ro-bind /lib /lib \
	--ro-bind /lib64 /lib64 \
	--ro-bind /bin /bin \
	/bin/bash
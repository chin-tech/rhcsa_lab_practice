#!/usr/bin/env bash

RHEL_VM_SIZE=40G

BONUS_DISK_SIZE=5G
SCRIPT_PATH=$(dirname "$(readlink -f $0)")
DISK_PATH="$SCRIPT_PATH/../disks"

RESET_ENV=$1

[[ ! -d "$DISK_PATH" ]] && mkdir disks

for disk in tree apples oranges; do
   disk_path="$DISK_PATH/$disk.qcow2"
   [[ ! -f $disk_path || -n $RESET_ENV ]] && qemu-img create -f qcow2 "$disk_path" $RHEL_VM_SIZE
done

for disk in cloud dev backs; do
   disk_path="$DISK_PATH/$disk.qcow2"
   [[ ! -f $disk_path || -n $RESET_ENV ]] && qemu-img create -f qcow2 "$disk_path" $BONUS_DISK_SIZE
done



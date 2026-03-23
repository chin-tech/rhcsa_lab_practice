#!/usr/bin/env bash

SCRIPT_PATH=$(dirname "$(readlink -f $0)")
drive_file="$SCRIPT_PATH/../disks/apples.qcow2"

qemu-system-x86_64 -enable-kvm -m 6G -cpu host -smp 2 \
   -drive file=$drive_file,format=qcow2,if=virtio \
   -netdev bridge,br=br0,id=net0 -device virtio-net-pci,netdev=net0,mac=52:54:00:12:30:30 \
   -netdev user,id=net1 -device virtio-net-pci,netdev=net1,mac=52:54:00:12:30:35 \
   -nographic -serial mon:stdio \
      -boot order=cn,menu=on

   # -vga virtio -display gtk \
   # -net nic,model=virtio -net user -netdev bridge,br=br0,id=net0 \
   # -netdev bridge,br=br0,id=net1 -device virtio-net-pci,netdev=net1,mac=52:54:00:12:30:57 \
   # -device virtio-net-pci,netdev=net0,mac=52:54:00:12:34:57  \
## cdrom boot -boot order=d


   # -drive file=pool_drive_1.qcow2,format=qcow2,if=virtio \
   # -drive file=pool_drive_2.qcow2,format=qcow2,if=virtio \
   # -drive file=pool_drive_3.qcow2,format=qcow2,if=virtio \

define Device/quantum_c6500xk-v1
	$(Device/FitVmlinux)
  $(Device/UBootUBI)
  DEVICE_VENDOR := Quantum
  DEVICE_MODEL := C6500XK
  DEVICE_VARIANT := 1.0
  DEVICE_ALT0_VENDOR := Axon
  DEVICE_ALT0_MODEL := C6500XK
  DEVICE_ALT0_VARIANT := 1.0
  DEVICE_PACKAGES += kmod-phy-aquantia airoha-en7573-firmware
endef
TARGET_DEVICES += quantum_c6500xk-v1

# Only the inner kernel payloads are built: the self-extracting kernel
# (zboot with the DTB appended) and a plain kernel/rootfs pair. The boot
# container the vendor bootloader expects is not generated in-tree.
define Device/zyxel_nr7102
  DEVICE_VENDOR := Zyxel
  DEVICE_MODEL := NR7102
  KERNEL_NAME := vmlinuz.bin
  KERNEL := kernel-bin | append-dtb
  IMAGES := kernel.bin rootfs.bin
  IMAGE/kernel.bin := append-kernel
  IMAGE/rootfs.bin := append-rootfs
  DEVICE_PACKAGES += kmod-usb3 kmod-usb-net-qmi-wwan kmod-usb-serial-option uqmi \
	kmod-mt7603 kmod-phy-realtek mdio-tools
endef
TARGET_DEVICES += zyxel_nr7102

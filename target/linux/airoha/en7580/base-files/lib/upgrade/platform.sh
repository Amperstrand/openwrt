REQUIRE_IMAGE_METADATA=1
RAMFS_COPY_BIN='fitblk fit_check_sign'

platform_do_upgrade() {
  local board=$(board_name)

  case "$board" in
  quantum,c6500xk-v1)
    PART_NAME="firmware"
    default_do_upgrade "$1"
    ;;
  zyxel,nr7102)
    # Refused in platform_check_image; never reached.
    return 1
    ;;
  *)
    nand_do_upgrade "$1"
    ;;
  esac
  sync
}

platform_check_image() {
  local board=$(board_name)

  case "$board" in
  zyxel,nr7102)
    # Upgrading from OpenWrt is not implemented for the vendor dual-image
    # layout yet; refuse instead of falling through to nand_do_upgrade.
    return 1
    ;;
  esac

  return 0
}

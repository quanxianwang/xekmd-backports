dnl #
dnl # Detect whether the target kernel has the i2c-designware Intel Xe
dnl # enablement (generic polling mode + poll-by-default when no IRQ +
dnl # parent-regmap quirk for "intel,xe-i2c").
dnl #
dnl # This branch does not check the target kernel. The check (kernel >= 6.17,
dnl # or an exported __i2c_dw_read_intr_mask() marker) is removed and the
dnl # kernel is always treated as having the i2c-designware Intel Xe support,
dnl # so BPM_XE_I2C_NOT_SUPPORTED is never defined and xe_i2c is always built.
dnl #
dnl # On a kernel without that i2c-designware support, xe_i2c registers the
dnl # i2c_designware platform device and its probe fails with
dnl # "IRQ index 0 not found" / "invalid resource" (KERN_ERR).
dnl #
AC_DEFUN([AC_XE_I2C_SUPPORTED], [])

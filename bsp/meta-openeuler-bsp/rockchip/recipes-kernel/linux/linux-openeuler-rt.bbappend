require recipes-kernel/linux/linux-rockchip.inc

python __anonymous () {
    if d.getVar('UNPACKDIR') is None:
        d.setVar('UNPACKDIR', d.getVar('WORKDIR'))
}

SRC_URI:remove = " \
    file://src-kernel-5.10/0001-apply-preempt-RT-patch.patch \
    file://src-kernel-5.10/0001-modify-openeuler_defconfig-for-rt62.patch \
"

SRC_URI:append = " \
    file://src-kernel-5.10-tag-rockchip/0001-apply-preempt-RT-patch.patch \
    file://patches/0001-fix-IRQ_WORK_INIT_HARD-panic.patch \
    file://patches/0002-fix-fiq_debugger.patch \
    file://patches/0002-fix_fpsimd_sched_panic.patch \
"

SRC_URI:append:rk3399 = " file://rk3399-picocom.dtsi \
        file://rk3399-picocom-scb600.dts \
        file://rk3399-picocom-scb605.dts \
        "

do_configure:append:scb600() {
    cp ${UNPACKDIR}/rk3399-picocom.dtsi ${S}/arch/arm64/boot/dts/rockchip
    cp ${UNPACKDIR}/rk3399-picocom-scb600.dts ${S}/arch/arm64/boot/dts/rockchip
}

do_configure:append:scb605() {
    cp ${UNPACKDIR}/rk3399-picocom.dtsi ${S}/arch/arm64/boot/dts/rockchip
    cp ${UNPACKDIR}/rk3399-picocom-scb605.dts ${S}/arch/arm64/boot/dts/rockchip
}

OPENEULER_REPO_NAMES += "src-kernel-5.10-tag-rockchip"

#add COMPATIBLE_MACHINE
COMPATIBLE_MACHINE = "ok3568|ryd-3568|ok3588|ok3399|roc-rk3588s-pc|orangepi4-lts|orangepi5|scb600|scb605"

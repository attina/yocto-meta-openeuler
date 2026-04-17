require recipes-kernel/linux/linux-rockchip.inc
include recipes-kernel/linux/linux-${MACHINE}.inc

# add COMPATIBLE_MACHINE
COMPATIBLE_MACHINE = "ok3568|tspi-3566|ryd-3568|ok3588|ok3399|orangepi4-lts|roc-rk3588s-pc|orangepi5|itx3588j"

python __anonymous () {
    if d.getVar('UNPACKDIR') is None:
        d.setVar('UNPACKDIR', d.getVar('WORKDIR'))
}

SRC_URI:append:itx3588j = " file://patches/0001-add-PCA_IO-defines-in-rockchip-inc.patch \
        file://rk3588-diff.dtsi \
        file://rk3588-firefly-core.dtsi \
        file://rk3588-firefly-itx-3588j-dual-mipi101-M101014-BE45-A1.dts \
        file://rk3588-firefly-itx-3588j-mipi101-BSD1218-A101KL68.dts \
        file://rk3588-firefly-itx-3588j-mipi101-BSD1218-A101KL68.dtsi \
        file://rk3588-firefly-itx-3588j-mipi101-M101014-BE45-A1-cam-2ms2m.dtsi \
        file://rk3588-firefly-itx-3588j-mipi101-M101014-BE45-A1.dts \
        file://rk3588-firefly-itx-3588j-mipi101-M101014-BE45-A1.dtsi \
        file://rk3588-firefly-itx-3588j-station-mipi101-M101014-BE45-A1.dts \
        file://rk3588-firefly-itx-3588j-tf-hdmi-mipi-rk628.dtsi \
        file://rk3588-firefly-itx-3588j.dts \
        file://rk3588-firefly-itx-3588j.dtsi \
        file://rk3588-firefly-itx-cam-2ms2m.dtsi \
        file://rk3588-firefly-itx-cam-8ms1m.dtsi \
        file://rk3588-firefly-port.dtsi \
        file://rk3588-firefly-rk806-single.dtsi \
        "
do_configure:append:itx3588j() {
    cp ${UNPACKDIR}/rk3588-diff.dtsi ${S}/arch/arm64/boot/dts/rockchip
    cp ${UNPACKDIR}/rk3588-firefly-core.dtsi ${S}/arch/arm64/boot/dts/rockchip
    cp ${UNPACKDIR}/rk3588-firefly-itx-3588j-dual-mipi101-M101014-BE45-A1.dts ${S}/arch/arm64/boot/dts/rockchip
    cp ${UNPACKDIR}/rk3588-firefly-itx-3588j-mipi101-BSD1218-A101KL68.dts ${S}/arch/arm64/boot/dts/rockchip
    cp ${UNPACKDIR}/rk3588-firefly-itx-3588j-mipi101-BSD1218-A101KL68.dtsi ${S}/arch/arm64/boot/dts/rockchip
    cp ${UNPACKDIR}/rk3588-firefly-itx-3588j-mipi101-M101014-BE45-A1-cam-2ms2m.dtsi ${S}/arch/arm64/boot/dts/rockchip
    cp ${UNPACKDIR}/rk3588-firefly-itx-3588j-mipi101-M101014-BE45-A1.dts ${S}/arch/arm64/boot/dts/rockchip
    cp ${UNPACKDIR}/rk3588-firefly-itx-3588j-mipi101-M101014-BE45-A1.dtsi ${S}/arch/arm64/boot/dts/rockchip
    cp ${UNPACKDIR}/rk3588-firefly-itx-3588j-station-mipi101-M101014-BE45-A1.dts ${S}/arch/arm64/boot/dts/rockchip
    cp ${UNPACKDIR}/rk3588-firefly-itx-3588j-tf-hdmi-mipi-rk628.dtsi ${S}/arch/arm64/boot/dts/rockchip
    cp ${UNPACKDIR}/rk3588-firefly-itx-3588j.dts ${S}/arch/arm64/boot/dts/rockchip
    cp ${UNPACKDIR}/rk3588-firefly-itx-3588j.dtsi ${S}/arch/arm64/boot/dts/rockchip
    cp ${UNPACKDIR}/rk3588-firefly-itx-cam-2ms2m.dtsi ${S}/arch/arm64/boot/dts/rockchip
    cp ${UNPACKDIR}/rk3588-firefly-itx-cam-8ms1m.dtsi ${S}/arch/arm64/boot/dts/rockchip
    cp ${UNPACKDIR}/rk3588-firefly-port.dtsi ${S}/arch/arm64/boot/dts/rockchip
    cp ${UNPACKDIR}/rk3588-firefly-rk806-single.dtsi ${S}/arch/arm64/boot/dts/rockchip
}
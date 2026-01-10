#! /bin/bash

git submodule init
git submodule sync
git submodule update

case "$1" in
	rpi)
		echo "Building for Raspberry Pi"
		source poky/oe-init-build-env build-rpi
		scripts/setup-build.sh build-rpi rpi
		bitbake core-image-base
		;;
	qemu)
		echo "Building for Qemu"
		source poky/oe-init-build-env build-qemu
		scripts/setup-build.sh build-qemu qemu
		bitbake core-image-minimal
		;;
	*)
		echo "Usage: $0 rpi|qemu"
	exit 1
esac

exit 0
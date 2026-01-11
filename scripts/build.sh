#! /bin/bash

git submodule init
git submodule sync
git submodule update

case "$1" in
	rpi)
		echo "Building for Raspberry Pi"
		echo "Setup Recipes"
		scripts/setup-build.sh build-rpi rpi
		echo "Setup Build Environment"
		source poky/oe-init-build-env build-rpi
		echo "###################  Build  ###################"
		bitbake core-image-base
		;;
	qemu)
		echo "Building for Qemu"
		echo "Setup Recipes"
		scripts/setup-build.sh build-qemu qemu
		echo "Setup Build Environment"
		source poky/oe-init-build-env build-qemu
		echo "###################  Build  ###################"
		bitbake core-image-minimal
		;;
	*)
		echo "Usage: $0 rpi|qemu"
	exit 1
esac

exit 0
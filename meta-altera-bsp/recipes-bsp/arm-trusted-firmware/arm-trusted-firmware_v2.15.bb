require arm-trusted-firmware.inc

LIC_FILES_CHKSUM = "file://docs/license.rst;md5=6ed7bace7b0bc63021c6eba7b524039e"

ATF_VERSION ?= "v2.15.1"
ATF_BRANCH ?= "socfpga_${ATF_VERSION}"
ATF_SRCREV ?= "2a8b09d5c0aa98235727c515170c233f7b15067a"

SRCREV = "${ATF_SRCREV}"

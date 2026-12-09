LIC_FILES_CHKSUM = "file://COPYING;md5=6bc538ed5bd9a7fc9398086aedcd7e46"

LINUX_VERSION ?= "6.18.53"
LINUX_VERSION_SUFFIX = "-lts"
LINUX_SRCREV ?= "5c155d9b367c5938b907f68e4ea8ae3ec27ebb22"
SRCREV = "${LINUX_SRCREV}"

do_kernel_configcheck[noexec] = "1"

include linux-socfpga.inc

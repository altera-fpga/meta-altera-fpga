FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRCREV = "${AUTOREV}"

XEN_REPO ?= "git://github.com/altera-fpga/xen-hypervisor.git"
XEN_PROT ?= "https"
XEN_REL ?= "4.22"
XEN_BRANCH = "stable-4.22"

SRC_URI = " \
        ${XEN_REPO};protocol=${XEN_PROT};branch=${XEN_BRANCH} \
        file://0001-python-pygrub-pass-DISTUTILS-xen-4.19.patch \
        file://0001-libxl_nocpuid-fix-build-error.patch \
        file://0001-tests-vpci-drop-explicit-g-use-4.22.patch \
        file://10-ether.network \
        file://10-xenbr0.netdev \
        file://10-xenbr0.network \
        file://nat-uplink.network \
        file://nat-xenbr0.network \
        file://xenbr0-dnsmasq.conf \
        file://xen-nat-forward.conf \
        file://xen-dom0-nat.service \
	"

FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRCREV = "${AUTOREV}"

XEN_REPO ?= "git://github.com/altera-fpga/xen-hypervisor.git"
XEN_PROT ?= "https"
XEN_REL ?= "4.22"
XEN_BRANCH = "stable-4.22"

SRC_URI = " \
	${XEN_REPO};protocol=${XEN_PROT};branch=${XEN_BRANCH} \
	file://0001-menuconfig-mconf-cfg-Allow-specification-of-ncurses-location.patch \
	file://0001-libxl_nocpuid-fix-build-error.patch \
	file://0001-efi-boot-warn-instead-of-fatal-exit-for-unverified-kernel.patch \
    file://0001-x86-hyperv-disable-hypercall-assisted-TLB-flush.patch \
    file://0001-x86-io_apic-don-t-panic-on-missing-legacy-timer-under.patch \
    file://hyperv-guest.cfg \
	"

# xen-syms embeds the build TMPDIR in its debug info by design; skip the check.
INSANE_SKIP:xen-dbg += "buildpaths"

do_deploy() {
    install -d ${DEPLOYDIR}

    if [ -f ${B}/xen/xen ]; then
        install -m 0644 ${B}/xen/xen ${DEPLOYDIR}/xen
    fi

    if [ -f ${B}/xen/xen.gz ]; then
        install -m 0644 ${B}/xen/xen.gz ${DEPLOYDIR}/xen.gz
    fi

    if [ -f ${B}/xen/xen.efi ]; then
        install -m 0644 ${B}/xen/xen.efi ${DEPLOYDIR}/xen.efi
    fi
}

addtask deploy before do_build after do_compile

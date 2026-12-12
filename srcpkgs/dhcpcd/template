# Template file for 'dhcpcd'
pkgname=dhcpcd
version=10.5.3
revision=1
build_style=configure
make_check_target=test
configure_args="
 --prefix=/usr --sbindir=/usr/bin --sysconfdir=/etc --rundir=/run/dhcpcd
 $(vopt_if privsep --privsepuser=_dhcpcd) $(vopt_enable privsep)"
hostmakedepends="pkg-config"
makedepends="eudev-libudev-devel"
short_desc="RFC2131 compliant DHCP client"
maintainer="Orphaned <orphan@voidlinux.org>"
license="BSD-2-Clause"
homepage="https://roy.marples.name/projects/dhcpcd"
changelog="https://github.com/NetworkConfiguration/dhcpcd/releases"
distfiles="https://github.com/NetworkConfiguration/dhcpcd/archive/refs/tags/v${version}.tar.gz"
checksum=b68bf57dc0cccf444ee1dca522a07f0547c5c78eca8649193a4cc490eac462d2
lib32disabled=yes
conf_files=/etc/dhcpcd.conf

system_accounts="_dhcpcd"
_dhcpcd_homedir="/var/db/dhcpcd"
make_dirs="/var/db/dhcpcd 0770 root _dhcpcd"

build_options="privsep"
desc_option_privsep="Enable privilege separation mode for the daemon"

post_install() {
	vsv dhcpcd
	vsv dhcpcd-eth0

	# Enable controlgroup by default, to make dhcpcd-ui work.
	vsed -e 's,^#\(controlgroup.*\),\1,' -i ${DESTDIR}/etc/dhcpcd.conf

	# License
	vlicense LICENSE
}

# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="ERALP5 executable fetched from Catbox"
HOMEPAGE="https://catbox.moe"
SRC_URI="https://files.catbox.moe/eralp5 -> ${P}"

LICENSE="all-rights-reserved"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="mirror bindist"

S="${WORKDIR}"

src_unpack() {
	cp "${DISTDIR}/${P}" "${S}/lintet" || die
}

src_install() {
	dobin "lintet"
}

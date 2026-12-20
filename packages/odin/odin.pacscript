pkgname="odin"
arch=("amd64")
pkgver="2026-12"
source=("https://github.com/${pkgname}-lang/Odin/archive/refs/tags/dev-${pkgver}.tar.gz")
depends=("clang")
makedepends=("make" "clang" "llvm-22")
maintainer=("Alxhr0 <alxhr0@proton.me>")
pkgdesc="Odin Programming Language"
sha256sums=("7e696509647cba80d67648ed65ae2302c490d50c6132314ba69fdacec38f5c1c")
license="Zlib"

build() {
  cd "Odin-dev-${pkgver}"

  make release-native -j"${NCPU}"
}

package() {
  cd "Odin-dev-${pkgver}"

  install -d "${pkgdir}/usr/"{bin,lib/"${pkgname}"}
  cp odin "${pkgdir}/usr/lib/${pkgname}/${pkgname}"
  cp -r base core shared vendor "${pkgdir}/usr/lib/${pkgname}/"
  ln -s "/usr/lib/${pkgname}/${pkgname}" "${pkgdir}/usr/bin/${pkgname}"
  install -Dm644 LICENSE "${pkgdir}/usr/share/licenses/${pkgname}/LICENSE"
  install -Dm644 PROPOSAL-PROCESS.md "${pkgdir}/usr/share/doc/${pkgname}/PROPOSAL-PROCESS.md"
  install -Dm644 README.md "${pkgdir}/usr/share/doc/${pkgname}/README.md"
}

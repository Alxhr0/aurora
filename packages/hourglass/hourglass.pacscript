pkgname="hourglass"
arch=("amd64")
pkgver="1.5.3"
source=("https://gitlab.com/Alxhr0/${pkgname}/-/archive/${pkgver}/${pkgname}-${pkgver}.tar.gz")
makedepends=("cargo | rustup")
maintainer=("Alxhr0 <alxhr0@proton.me>")
pkgdesc="Get install date of the system"
sha256sums=("1dd8577db10d73b47238ef9e952b98c1cb008076a669a7d61d8f6d1439a215fb")
external_connection=true
license="MIT"

build() {
  cd "${pkgname}-${pkgver}"
  export RUSTUP_TOOLCHAIN=stable
  cargo build -j"${NCPU}" --locked --release
}

package() {
  cd "${pkgname}-${pkgver}"
  install -Dm755 target/release/hourglass -t "${pkgdir}/usr/bin"

  install -Dm644 LICENSE -t "${pkgdir}/usr/share/licenses/${pkgname}"
}

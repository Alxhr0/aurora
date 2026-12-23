pkgname="jpegoptim"
arch=("amd64")
pkgver="1.5.7"
source=("https://github.com/tjko/${pkgname}/archive/refs/tags/v${pkgver}.tar.gz")
makedepends=("gcc" "make" "libjpeg-dev")
maintainer=("Alxhr0 <alxhr0@proton.me>")
pkgdesc="utility to optimize/compress JPEG files"
sha256sums=("2a445c03ec6cd9d0b2474ae2db039ff0a54554ebcf44e69e41d86c3e821dae92")
license=("GPL-3.0")

build() {
  cd "${pkgname}-${pkgver}"
  ./configure --prefix=/usr

  make -j"${NCPU}"
  make strip -j"${NCPU}"
}

package() {
  cd "${pkgname}-${pkgver}"
  make install DESTDIR="${pkgdir}"
}

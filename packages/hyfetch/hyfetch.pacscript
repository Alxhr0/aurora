pkgname="hyfetch"
arch=("amd64")
pkgver="2.1.1"
source=("https://github.com/hykilpikonna/${pkgname}/archive/refs/tags/${pkgver}.tar.gz")
makedepends=("cargo | rustup")
maintainer=("Alxhr0 <alxhr0@proton.me>")
pkgdesc="🏳️‍🌈 🏳️‍⚧️ Neofetch with LGBTQ+ pride flags!"
sha256sums=("")
external_connection=true
license="MIT"

build() {
  cd "${pkgname}-${pkgver}"
  export RUSTUP_TOOLCHAIN=stable
  cargo build -j"${NCPU}" --locked --release
}

package() {
  cd "${pkgname}-${pkgver}"
  install -Dm755 target/release/hyfetch -t "${pkgdir}/usr/bin"
  install -Dm755 neofetch "${pkgdir}/usr/bin/neowofetch"

  install -Dm644 ./hyfetch/scripts/autocomplete.bash "${pkgdir}/usr/share/bash-completion/completions/hyfetch"
  install -Dm644 ./hyfetch/scripts/autocomplete.zsh "${pkgdir}/usr/share/zsh/site-functions/_hyfetch"
  install -Dm644 ./hyfetch/scripts/autocomplete.csh "${pkgdir}/etc/profile.d/hyfetch"

  install -Dm644 LICENSE.md -t "${pkgdir}/usr/share/licenses/${pkgname}"
}

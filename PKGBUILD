# Maintainer: Kristoffer Haugland <stappmus at gmail dot com>

pkgname=omarchy-activity-dashboard-power-helper
pkgver=2.2.0
pkgrel=1
pkgdesc="Optional root-only native RAPL reader for the Omarchy Activity Dashboard plugin"
arch=('x86_64')
url="https://github.com/ShahinMohamed/omarchy-activity-monitor"
license=('MIT')
depends=('gcc-libs' 'glibc' 'sudo')
makedepends=('gcc' 'make')
options=('!debug')
source=(
  'activity-sampler.cpp'
  'Makefile'
  'shahin-activity-dashboard.sudoers'
  'README.md'
  'LICENSE'
)
sha256sums=('bd5c6c9e219d7e08ea47b2bb88f1c09c0586f0d7f5bb86a350a36224fac47f49'
            '2ea69385047c3a1d1893378e2866a464cba7ae28040c0add8a3eaa80f94700a3'
            '3c9fd797377f259e3bb1815e9e7db9fbd33709f8bf28f87a64a580197b8a54a0'
            '3b4fd7e5928ad749e37d5ba58c6878d379507cd1dcc8bc71ff8fb877a6a20b42'
            '8a4b988be902d5e2e7d6c023fd4c90677d5aaa818098df48d34a2f0eee7caab0')

build() {
  make activity-sampler
}

check() {
  [[ $(./activity-sampler --version) == 'activity-sampler 2.2.0' ]]
  grep -Fxq \
    '%wheel ALL=(root) NOPASSWD: /usr/lib/shahin-activity-dashboard/activity-sampler --activity-process-power-reader' \
    shahin-activity-dashboard.sudoers
  if command -v visudo >/dev/null 2>&1; then
    visudo -cf shahin-activity-dashboard.sudoers >/dev/null
  fi
}

package() {
  install -Dm755 activity-sampler \
    "$pkgdir/usr/lib/shahin-activity-dashboard/activity-sampler"
  install -Dm440 shahin-activity-dashboard.sudoers \
    "$pkgdir/etc/sudoers.d/shahin-activity-dashboard"
  install -Dm644 README.md \
    "$pkgdir/usr/share/doc/$pkgname/README.md"
  install -Dm644 LICENSE \
    "$pkgdir/usr/share/licenses/$pkgname/LICENSE"
}

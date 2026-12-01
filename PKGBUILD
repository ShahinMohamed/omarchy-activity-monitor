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
            '34adbfdc3b4c096f10fd4a86686d6dd6d92046e72cc67c5febc6a6e565a8cbe2'
            '3c9fd797377f259e3bb1815e9e7db9fbd33709f8bf28f87a64a580197b8a54a0'
            'fc52d967f9f7775cfcea883bf73715649d28ba985a1cff4ee542041cbbd5a70b'
            '8a4b988be902d5e2e7d6c023fd4c90677d5aaa818098df48d34a2f0eee7caab0')

build() {
  make activity-sampler
}

check() {
  [[ $(./build/activity-sampler --version) == 'activity-sampler 2.2.0' ]]
  grep -Fxq \
    '%wheel ALL=(root) NOPASSWD: /usr/lib/shahin-activity-dashboard/activity-sampler --activity-process-power-reader' \
    shahin-activity-dashboard.sudoers
  if command -v visudo >/dev/null 2>&1; then
    visudo -cf shahin-activity-dashboard.sudoers >/dev/null
  fi
}

package() {
  install -Dm755 build/activity-sampler \
    "$pkgdir/usr/lib/shahin-activity-dashboard/activity-sampler"
  install -Dm440 shahin-activity-dashboard.sudoers \
    "$pkgdir/etc/sudoers.d/shahin-activity-dashboard"
  install -Dm644 README.md \
    "$pkgdir/usr/share/doc/$pkgname/README.md"
  install -Dm644 LICENSE \
    "$pkgdir/usr/share/licenses/$pkgname/LICENSE"
}

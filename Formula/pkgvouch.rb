class Pkgvouch < Formula
  desc "Polyglot pre-install package integrity, provenance, and slopsquatting firewall"
  homepage "https://github.com/apebrahimi/pkgvouch"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/apebrahimi/pkgvouch/releases/download/v0.1.0/pkgvouch-darwin-arm64"
      sha256 "7d65f5f1b883944b7ff52f4edf0be43fdad39404f2382b4721abf1b8186b65cb"
    else
      url "https://github.com/apebrahimi/pkgvouch/releases/download/v0.1.0/pkgvouch-darwin-amd64"
      sha256 "98c3d1605266de57831251fa45fa000c6f32c34013059d55fcd3fc7a1c433647"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/apebrahimi/pkgvouch/releases/download/v0.1.0/pkgvouch-linux-arm64"
      sha256 "7618624e91d9a0b83e4aa1472caacc10954c9136b7dd93162bc097c23c7818d6"
    else
      url "https://github.com/apebrahimi/pkgvouch/releases/download/v0.1.0/pkgvouch-linux-amd64"
      sha256 "6823a2b9f7318b17ba572e63a11f14e5d6e01e8425051f69d787629cb909f187"
    end
  end

  def install
    binary = Dir.glob("pkgvouch-*").first
    raise "pkgvouch binary asset not found" unless binary
    bin.install binary => "pkgvouch"
  end

  test do
    assert_match "pkgvouch #{version}", shell_output("#{bin}/pkgvouch --version")
  end
end

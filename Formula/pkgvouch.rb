class Pkgvouch < Formula
  desc "Polyglot pre-install package integrity, provenance, and slopsquatting firewall"
  homepage "https://github.com/apebrahimi/pkgvouch"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/apebrahimi/pkgvouch/releases/download/v0.1.1/pkgvouch-darwin-arm64"
      sha256 "f461a42fa5e9c146e49b70be5f1f984ad868abb63fa00f55ac663fe574028f44"
    else
      url "https://github.com/apebrahimi/pkgvouch/releases/download/v0.1.1/pkgvouch-darwin-amd64"
      sha256 "87682ea510fdc4ba6dd9fe00fc5e0c7a987440cfada5c57a9b57d67762c64d4a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/apebrahimi/pkgvouch/releases/download/v0.1.1/pkgvouch-linux-arm64"
      sha256 "345903a041d701b1e04a4b385380388edc71309f1df89a241cc42879539f3424"
    else
      url "https://github.com/apebrahimi/pkgvouch/releases/download/v0.1.1/pkgvouch-linux-amd64"
      sha256 "02c83dce6ab4dbc4e339decf38d8b5354aa7a13b97f451ce602739f3e441d24a"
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

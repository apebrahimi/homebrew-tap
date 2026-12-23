class Pkgvouch < Formula
  desc "Polyglot pre-install package integrity, provenance, and slopsquatting firewall"
  homepage "https://github.com/apebrahimi/pkgvouch"
  version "0.2.0"
  license "Apache-2.0"
  on_macos do
    on_arm do
      url "https://github.com/apebrahimi/pkgvouch/releases/download/v0.2.0/pkgvouch-darwin-arm64"
      sha256 "ff00f6b55e10e3584d5b02f830ca1e988ae3978b8f854e9a598cfc7705e6179e"
    end
    on_intel do
      url "https://github.com/apebrahimi/pkgvouch/releases/download/v0.2.0/pkgvouch-darwin-amd64"
      sha256 "161b85f0c5bb9cbdf45c26e0d4234d5939788cd41f19afbdde7e84f7427b6d77"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/apebrahimi/pkgvouch/releases/download/v0.2.0/pkgvouch-linux-arm64"
      sha256 "e167d9c3ef47fc23370f25ecdf1fa8b69cd39e42032f37e14e5f03933b36b8e6"
    end
    on_intel do
      url "https://github.com/apebrahimi/pkgvouch/releases/download/v0.2.0/pkgvouch-linux-amd64"
      sha256 "0e0395f66c031f2b1994437d92a392ddbdbb48791191a6816435f3b884680e9d"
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

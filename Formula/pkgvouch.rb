class Pkgvouch < Formula
  desc "Polyglot pre-install package integrity, cryptographic provenance, and slopsquatting firewall"
  homepage "https://github.com/apebrahimi/pkgvouch"
  version "0.1.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/apebrahimi/pkgvouch/releases/download/v0.1.4/pkgvouch-darwin-arm64"
      sha256 "53a0443b4eb37e220487f2748db9efe47769ea94664b0acb5c01a8116914465a"
    end
    on_intel do
      url "https://github.com/apebrahimi/pkgvouch/releases/download/v0.1.4/pkgvouch-darwin-amd64"
      sha256 "7dfded7d10d26011abaf12350870cbb07a30ff69a0f27886d6f096ea6deece43"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/apebrahimi/pkgvouch/releases/download/v0.1.4/pkgvouch-linux-arm64"
      sha256 "5afcf49408dc43dc3e1277a7e9d9ab0cab158c37205deafbfb35955fd35b82ad"
    end
    on_intel do
      url "https://github.com/apebrahimi/pkgvouch/releases/download/v0.1.4/pkgvouch-linux-amd64"
      sha256 "5662ea31c72a2312935300cd773d9ed278afba7f50acc596fa2e405fc95128a2"
    end
  end

  def install
    binary = Dir["pkgvouch-*"].first
    bin.install binary => "pkgvouch"
  end

  test do
    assert_match "pkgvouch #{version}", shell_output("#{bin}/pkgvouch --version")
    output = shell_output("#{bin}/pkgvouch check --offline --json npm:zod")
    assert_match "\"decision\": \"allow\"", output
  end
end

class Pkgvouch < Formula
  desc "Polyglot pre-install package integrity, cryptographic provenance, and slopsquatting firewall"
  homepage "https://github.com/apebrahimi/pkgvouch"
  version "0.1.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/apebrahimi/pkgvouch/releases/download/v0.1.3/pkgvouch-darwin-arm64"
      sha256 "2ef8f5fc5601bf797373bef5bd7531e6b4acfd2a51594ce942c18c97973b2e15"
    end
    on_intel do
      url "https://github.com/apebrahimi/pkgvouch/releases/download/v0.1.3/pkgvouch-darwin-amd64"
      sha256 "59d0f4461369d6b194aa7bdec6b94fc60909875f67af8d377968cfe2f3a56d95"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/apebrahimi/pkgvouch/releases/download/v0.1.3/pkgvouch-linux-arm64"
      sha256 "70b6cb4e4c55cea94954ae2ba27d4dd1f9cefbaef46d37a5184adbfe89453f7f"
    end
    on_intel do
      url "https://github.com/apebrahimi/pkgvouch/releases/download/v0.1.3/pkgvouch-linux-amd64"
      sha256 "bb0b7e202b1beeacefe81475109bf8a29dc583ec0bcc06511553775b45b9c5c0"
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

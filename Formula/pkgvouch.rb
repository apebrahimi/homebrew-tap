class Pkgvouch < Formula
  desc "Polyglot pre-install package integrity, provenance, and slopsquatting firewall"
  homepage "https://github.com/apebrahimi/pkgvouch"
  version "0.2.1"
  license "Apache-2.0"
  on_macos do
    on_arm do
      url "https://github.com/apebrahimi/pkgvouch/releases/download/v0.2.1/pkgvouch-darwin-arm64"
      sha256 "75fa83b5e7e1883fcb81a3969af999e9cb6888ddfb921f3e80cc152a659ffd13"
    end
    on_intel do
      url "https://github.com/apebrahimi/pkgvouch/releases/download/v0.2.1/pkgvouch-darwin-amd64"
      sha256 "be6235e7c8482de17ce7a8effcf4314aaa2825c63c7ccc4dd1174197a0cf57f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/apebrahimi/pkgvouch/releases/download/v0.2.1/pkgvouch-linux-arm64"
      sha256 "28d2920a3c24300b41e41fbb55701ff5e5c798433ab1b1fd643e8fb3b171f023"
    end
    on_intel do
      url "https://github.com/apebrahimi/pkgvouch/releases/download/v0.2.1/pkgvouch-linux-amd64"
      sha256 "227b4b22a9d3b2aabf5e8e43876b3c5ad796b0d50aab4418fd22b50860e5a0c6"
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

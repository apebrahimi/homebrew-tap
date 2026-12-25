class Proofvouch < Formula
  desc "Local offline Z3 SMT verification gate for code contracts and access policies"
  homepage "https://github.com/apebrahimi/proofvouch"
  version "0.1.0"
  license "Apache-2.0"
  depends_on "z3"

  on_macos do
    on_arm do
      url "https://github.com/apebrahimi/proofvouch/releases/download/v0.1.0/proofvouch-darwin-arm64"
      sha256 "67e82d584b97a232f4c28c28bb2784e3e1289c6421f07404c6d8d41a9665921f"
    end
    on_intel do
      url "https://github.com/apebrahimi/proofvouch/releases/download/v0.1.0/proofvouch-darwin-amd64"
      sha256 "f69d19d086ea98c0784e95472f89db9d1eb13fcaadee5f2326f09564b3a9842f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/apebrahimi/proofvouch/releases/download/v0.1.0/proofvouch-linux-arm64"
      sha256 "93897175f5df9bac47827e9f83f80e6bf02e278462305f3ec38cd97412279b3c"
    end
    on_intel do
      url "https://github.com/apebrahimi/proofvouch/releases/download/v0.1.0/proofvouch-linux-amd64"
      sha256 "388abdf5db042d5895d7d1bb1b3bc3b02ab10a340223791ba0eeef76e2b4076c"
    end
  end

  def install
    binary = Dir.glob("proofvouch-*").first
    raise "proofvouch binary asset not found" unless binary
    bin.install binary => "proofvouch"
  end

  test do
    assert_match "proofvouch #{version}", shell_output("#{bin}/proofvouch --version")
    (testpath/"calc.py").write("def add_pos(a: int, b: int) -> int:\n    # @requires a >= 0 and b >= 0\n    # @ensures result >= a\n    return a + b\n")
    assert_match "PROVED", shell_output("#{bin}/proofvouch verify #{testpath}/calc.py")
  end
end

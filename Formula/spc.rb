class Spc < Formula
  desc "CLI and terminal UI for the University of Bern Service Portal"
  homepage "https://github.com/id-unibe-ch/spc"
  url "https://github.com/id-unibe-ch/spc/releases/download/v0.5.0/spc-v0.5.0-aarch64-apple-darwin.tar.gz"
  sha256 "aa7509d74a762d1f236ec419f0a626ee58f9a968a603f7fdf7044447389e69f0"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "spc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/spc --version")
  end
end

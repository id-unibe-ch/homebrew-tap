class Spc < Formula
  desc "CLI and terminal UI for the University of Bern Service Portal"
  homepage "https://github.com/id-unibe-ch/spc"
  url "https://github.com/id-unibe-ch/spc/releases/download/v0.4.2/spc-v0.4.2-aarch64-apple-darwin.tar.gz"
  version "0.4.2"
  sha256 "a0ff968deb364034849331ef3c722f6493cd5d7d918de18927ee8d04d5f0c884"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "spc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/spc --version")
  end
end

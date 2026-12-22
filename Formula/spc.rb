class Spc < Formula
  desc "CLI and terminal UI for the University of Bern Service Portal"
  homepage "https://github.com/id-unibe-ch/spc"
  url "https://github.com/id-unibe-ch/spc/releases/download/v0.4.1/spc-v0.4.1-aarch64-apple-darwin.tar.gz"
  version "0.4.1"
  sha256 "2d52fcc64313dc6ece85f2636440b1ee6972e11ff300fa4ad72124c0fb94c208"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "spc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/spc --version")
  end
end

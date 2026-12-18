class Spc < Formula
  desc "CLI and terminal UI for the University of Bern Service Portal"
  homepage "https://github.com/id-unibe-ch/spc"
  url "https://github.com/id-unibe-ch/spc/releases/download/v0.1.1/spc-v0.1.1-aarch64-apple-darwin.tar.gz"
  version "0.1.1"
  sha256 "d83a9dd374f50adee8fce91199cf69b86f0bfb0015c53ca3f9054c5671424c39"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "spc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/spc --version")
  end
end

class Spc < Formula
  desc "CLI and terminal UI for the University of Bern Service Portal"
  homepage "https://github.com/id-unibe-ch/spc"
  url "https://github.com/id-unibe-ch/spc/releases/download/v0.6.0/spc-v0.6.0-aarch64-apple-darwin.tar.gz"
  sha256 "536ecd2da4e67d1902ae25005d86171e3e473cc61a26f9e54440e7485ac79d71"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "spc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/spc --version")
  end
end

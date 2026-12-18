class Spc < Formula
  desc "CLI and terminal UI for the University of Bern Service Portal"
  homepage "https://github.com/id-unibe-ch/spc"
  url "https://github.com/id-unibe-ch/spc/releases/download/v0.2.0/spc-v0.2.0-aarch64-apple-darwin.tar.gz"
  version "0.2.0"
  sha256 "e46f96d3ce1147bccc7066ff051cc4e034971b0c2d0530197cf7d0d64a71b94f"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "spc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/spc --version")
  end
end

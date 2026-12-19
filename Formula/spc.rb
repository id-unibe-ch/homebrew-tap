class Spc < Formula
  desc "CLI and terminal UI for the University of Bern Service Portal"
  homepage "https://github.com/id-unibe-ch/spc"
  url "https://github.com/id-unibe-ch/spc/releases/download/v0.3.0/spc-v0.3.0-aarch64-apple-darwin.tar.gz"
  version "0.3.0"
  sha256 "788b82aeeffbc659328f7c2e5086aa75d4295b0e740160b0bada02987e8d6351"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "spc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/spc --version")
  end
end

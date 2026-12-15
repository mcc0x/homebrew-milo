class Milo < Formula
  desc "Git-aware file, history, diff and usage panes for your terminal"
  homepage "https://usemilo.net"
  url "https://github.com/mcc0x/milo/releases/download/v0.2.2/milo-aarch64-apple-darwin", using: :nounzip
  version "0.2.2"
  sha256 "1f1fe5de04c0922d7867a65998872c80ebc840ab3c5a08b8c4e6863275c98d73"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :ventura

  def install
    bin.install "milo-aarch64-apple-darwin" => "milo"
  end

  test do
    assert_equal "milo #{version}", shell_output("#{bin}/milo --version").strip
  end
end

class Milo < Formula
  desc "Git-aware file, history, diff and usage panes for your terminal"
  homepage "https://usemilo.net"
  url "https://github.com/mcc0x/milo/releases/download/v0.2.1/milo-aarch64-apple-darwin", using: :nounzip
  version "0.2.1"
  sha256 "712485340f879d686e7e613665f0b995e89c663f9ea345588af0a19396724dae"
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

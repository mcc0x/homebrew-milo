class Milo < Formula
  desc "Git-aware file, history, diff and usage panes for your terminal"
  homepage "https://usemilo.net"
  url "https://github.com/mcc0x/milo/releases/download/v0.2.0/milo-aarch64-apple-darwin", using: :nounzip
  version "0.2.0"
  sha256 "e52a67bd03bb742392067a3170b4a2f520bb9f0e6b7a347b4801a516808305da"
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

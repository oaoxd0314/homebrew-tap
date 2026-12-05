class ShiftOut < Formula
  desc "Find and clear what fills macOS System Data"
  homepage "https://github.com/oaoxd0314/shift-out"
  url "https://github.com/oaoxd0314/shift-out/releases/download/v0.1.1/shift-out-aarch64-apple-darwin.tar.gz"
  sha256 "9472148d1412d62889ec0b628e020a7f5727395964c67453e745593c42217d1f"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "shift-out"
  end

  test do
    assert_match "Usage", shell_output("#{bin}/shift-out --help")
  end
end

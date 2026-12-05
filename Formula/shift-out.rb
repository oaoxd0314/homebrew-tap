class ShiftOut < Formula
  desc "Find and clear what fills macOS System Data"
  homepage "https://github.com/oaoxd0314/shift-out"
  url "https://github.com/oaoxd0314/shift-out/releases/download/v0.1.3/shift-out-aarch64-apple-darwin.tar.gz"
  sha256 "b0e4e2126472e79ec109284fa3e9b3ff9c9e09c24de3f057ded89365dde0e483"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "shift-out"
  end

  test do
    assert_match "Usage", shell_output("#{bin}/shift-out --help")
  end
end

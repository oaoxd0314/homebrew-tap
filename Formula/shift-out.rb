class ShiftOut < Formula
  desc "Find and clear what fills macOS System Data"
  homepage "https://github.com/oaoxd0314/shift-out"
  url "https://github.com/oaoxd0314/shift-out/releases/download/v0.1.2/shift-out-aarch64-apple-darwin.tar.gz"
  sha256 "2f0b63330e2f84e29ed340e5a812cc14c5183f08d6487d2cb5adca45581f1fcc"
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

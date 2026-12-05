cask "shift-out" do
  version "0.1.2"
  sha256 "e20555ff3189c1682bfe619b2bfdb0e01ba8a49c3c37e848c6c3578a322ec880"

  url "https://github.com/oaoxd0314/shift-out/releases/download/v#{version}/shift-out-aarch64-apple-darwin.dmg"
  name "Shift Out"
  desc "Find and clear what fills System Data"
  homepage "https://github.com/oaoxd0314/shift-out"

  depends_on arch: :arm64
  depends_on :macos

  app "Shift Out.app"

  caveats <<~EOS
    Shift Out is ad-hoc signed and not notarized, so macOS blocks the first launch.
    Open it once, dismiss the warning, then allow it in
    System Settings > Privacy & Security with "Open Anyway".
  EOS
end

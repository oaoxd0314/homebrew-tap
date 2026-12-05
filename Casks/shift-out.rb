cask "shift-out" do
  version "0.1.3"
  sha256 "e2f32fdc3b5b78575b4fdb10a0d586054c1fe9e3b75aa78a1aa662c15d5ecfdc"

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

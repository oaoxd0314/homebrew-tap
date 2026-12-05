cask "shift-out" do
  version "0.1.1"
  sha256 "d11da5c058285f22056534a3683a05ccb8b97fba7c8e5ef830c729ee5b7d3c43"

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

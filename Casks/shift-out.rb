cask "shift-out" do
  version "0.1.0"
  sha256 "e82cf408eb8284948ce3f4e3137c2fd5a75949b7c6d62a8f9aaa934c753f4710"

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

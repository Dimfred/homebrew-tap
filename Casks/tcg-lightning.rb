cask "tcg-lightning" do
  version "0.1.38"
  sha256 "5e864a1a423e75a9056d3245cc172a4409c2c7c2aea79d5866836e38c4ee38c0"

  url "https://github.com/Dimfred/tcg-lightning/releases/download/v#{version}/macos-tcg-lightning_#{version}_aarch64.dmg"
  name "TCG Lightning"
  desc "AI Powered Deck Building App"
  homepage "https://github.com/Dimfred/tcg-lightning"

  depends_on macos: :monterey
  depends_on arch: :arm64

  app "tcg-lightning.app"

  zap trash: [
    "~/Library/Application Support/com.tcglightning.desktop",
    "~/Library/Caches/com.tcglightning.desktop",
    "~/Library/Preferences/com.tcglightning.desktop.plist",
  ]
end

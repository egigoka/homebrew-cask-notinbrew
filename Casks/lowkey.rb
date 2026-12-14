cask "lowkey" do
  version "0.1.4"
  sha256 "950ae11a16e55d86d2bad73c23f1c12810db179d2fba5a7cbd4a3c0794473db7"

  url "https://github.com/bobuk-io/lowkey/releases/download/v#{version}/lowkey-#{version}-universal.zip"
  name "lowkey"
  desc "Minimal WebKit browser with per-site profiles and aliases"
  homepage "https://bobuk.io/apps/lowkey/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "lowkey.app"

  zap trash: [
    "~/.config/lowkey",
    "~/Library/Application Support/Lowkey",
    "~/Library/Caches/io.bobuk.lowkey",
    "~/Library/Preferences/io.bobuk.lowkey.plist",
    "~/Library/Saved Application State/io.bobuk.lowkey.savedState",
    "~/Library/WebKit/io.bobuk.lowkey",
  ]
end

cask "lowkey" do
  version "0.1.4-patched"
  sha256 "67a04711daff49e64e2c44119aacd32d360b9928c03f828fba6b9cdbe91d4134"

  url "https://github.com/egigoka/lowkey/releases/download/v#{version}/lowkey-#{version}-universal.zip"
  name "lowkey"
  desc "Minimal WebKit browser with per-site profiles, aliases, and background scripting"
  homepage "https://github.com/egigoka/lowkey"

  livecheck do
    url :url
    strategy :github_latest
    regex(/^v?(\d+(?:\.\d+)+-patched)$/i)
  end

  depends_on macos: :sonoma

  app "lowkey.app"
  binary "#{appdir}/lowkey.app/Contents/Helpers/lowkeyctl"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/lowkey.app"]
  end

  zap trash: [
    "~/.config/lowkey",
    "~/Library/Application Support/Lowkey",
    "~/Library/Caches/io.bobuk.lowkey",
    "~/Library/Preferences/io.bobuk.lowkey.plist",
    "~/Library/Saved Application State/io.bobuk.lowkey.savedState",
    "~/Library/WebKit/io.bobuk.lowkey",
  ]
end

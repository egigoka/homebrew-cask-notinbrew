cask "groundwork" do
  version "0.1.1"
  sha256 "2caa4246eccc7efa11194501e9e886a4f5bfc60de85d6497dd8424bc25cbb8e3"

  url "https://github.com/bobuk-io/groundwork/releases/download/v#{version}/Groundwork-#{version}-universal.zip"
  name "Groundwork"
  desc "Checklist for preparing a new machine for development"
  homepage "https://bobuk.io/apps/groundwork/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Groundwork.app"
  binary "#{appdir}/Groundwork.app/Contents/MacOS/Groundwork", target: "groundwork"

  zap trash: [
    "~/.config/groundwork",
    "~/Library/Preferences/io.bobuk.groundwork.plist",
    "~/Library/Saved Application State/io.bobuk.groundwork.savedState",
  ]
end

cask "groundwork" do
  version "0.1.0"
  sha256 "7d849ef4138d02c701fff9364e33a649f2f255e596ef2e9985e61982c67382ef"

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

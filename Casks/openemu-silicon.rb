cask "openemu-silicon" do
  version "1.5.0"
  sha256 "fd6dfdfab89a1f2519a17085e4e37bbdf546c83439ddaf717f9e7a15c2a2f8b8"

  url "https://github.com/nickybmon/OpenEmu-Silicon/releases/download/v#{version}/OpenEmu-Silicon.dmg"
  name "OpenEmu Silicon"
  desc "Native ARM64/Apple Silicon port of OpenEmu for M Series Macs"
  homepage "https://github.com/nickybmon/OpenEmu-Silicon"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "OpenEmu.app"
end

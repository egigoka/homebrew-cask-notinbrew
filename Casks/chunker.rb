cask "chunker" do
  version "1.22.1"

  on_arm do
    sha256 "4ec99600e7baa7dc7b5a8d81217472081aa2c9bac8baa09d39d579e572830d2e"

    url "https://github.com/HiveGamesOSS/Chunker/releases/download/#{version}/Chunker-#{version}-arm64-mac.dmg"
  end
  on_intel do
    sha256 "fa537508cd23e8343ec673aabc51c454df50c386e6027ad68028d218c8c05839"

    url "https://github.com/HiveGamesOSS/Chunker/releases/download/#{version}/Chunker-#{version}-amd64-mac.dmg"
  end

  name "Chunker"
  desc "Minecraft world converter between Java and Bedrock editions"
  homepage "https://github.com/HiveGamesOSS/Chunker"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Chunker.app"
end

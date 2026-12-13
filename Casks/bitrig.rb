cask "bitrig" do
  version "0.37.2"
  sha256 "675f116de522e65e074f22623f31ba638661a5c4f4c85ef4fbfb0d126c850222"

  url "https://downloads.bitrig.com/bitrig-#{version}.zip"
  name "Bitrig"
  desc "AI app builder for Apple platforms with a 3D device simulator"
  homepage "https://bitrig.com/"

  livecheck do
    url "https://app.bitrig.com/download/latest"
    regex(/bitrig[._-]v?(\d+(?:\.\d+)+)\.zip/i)
    strategy :header_match
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Bitrig.app"
end

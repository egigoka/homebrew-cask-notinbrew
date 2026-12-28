cask "bitrig" do
  version "0.39.1"
  sha256 "8fb75b2bc6d7c0e84de56d5e73b03ba57e4e52e015feafabae76db59a5ae6f2f"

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

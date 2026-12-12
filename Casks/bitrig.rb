cask "bitrig" do
  version "0.37.1"
  sha256 "7341faa9573a04ea65ea1f15cb8a019ce6d53f4447b938490703606ba3cc8c11"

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

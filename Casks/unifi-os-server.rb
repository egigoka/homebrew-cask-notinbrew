cask "unifi-os-server" do
  version "6.0.27"

  on_arm do
    sha256 "39035d34a3a352c5c5fec55ff856ab1a07190b0294aee78390e1901198de8770"

    url "https://fw-download.ubnt.com/data/unifi-os-server/81f2-macOS-dmg-arm64-#{version}-c57bace5-ec27-58f0-8423-6483ccc0f8d7.dmg"
  end
  on_intel do
    sha256 "f9f921672be1fd8fde8a3999cb6ba3fadb02b634fa4f44f47fc5d95ce1433277"

    url "https://fw-download.ubnt.com/data/unifi-os-server/55c1-macOS-dmg-amd64-#{version}-bd366c24-b376-5b64-b16f-81117d77dc8d.dmg"
  end

  name "UniFi OS Server"
  desc "Self-hosted server for UniFi applications"
  homepage "https://ui.com/download"

  livecheck do
    url "https://community.svc.ui.com/", post_json: {
      query:     <<~GRAPHQL,
        query Releases($groupId: ID!, $limit: Int!) {
          releases(groupId: $groupId, limit: $limit) {
            items { version stage status }
          }
        }
      GRAPHQL
      variables: {
        groupId: "76650b06-fc47-4892-9c12-25c64c39f842",
        limit:   20,
      },
    }
    strategy :json do |json|
      json.dig("data", "releases", "items").filter_map do |release|
        next if release["stage"] != "GA" || release["status"] != "PUBLISHED"

        release["version"]
      end
    end
  end

  depends_on macos: :monterey

  app "UniFi OS Server.app"
end

cask "unifi-os-server" do
  version "6.0.24"

  on_arm do
    sha256 "3b8a5b481acba24be0777dc14a695cbb629c13a5221a9accbde3c67285b33800"

    url "https://fw-download.ubnt.com/data/unifi-os-server/fdbe-macOS-dmg-arm64-#{version}-594c9a80-7822-5d06-b9cb-d1daf3b97721.dmg"
  end
  on_intel do
    sha256 "1019a3043a8520362bd0502ceb21f5f6b1949f3baedd45e9b4aeefd971dff3e6"

    url "https://fw-download.ubnt.com/data/unifi-os-server/72d9-macOS-dmg-amd64-#{version}-2d03150a-8079-5745-82b6-379d78c4c677.dmg"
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

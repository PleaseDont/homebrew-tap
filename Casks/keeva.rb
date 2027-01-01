cask "keeva" do
  version "1.2.4"
  sha256 "13db8dad1fa368f68c5b7e857a239e84305bad5da6bed59594042ca01252f11d"

  url "https://github.com/iamdennisme/keeva/releases/download/v#{version}/Keeva-#{version}-macos-arm64.dmg"
  name "Keeva"
  desc "Local-first KeePass password manager"
  homepage "https://github.com/iamdennisme/keeva"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Keeva.app"

  zap trash: [
    "~/Library/Application Support/keeva",
    "~/Library/Saved Application State/tech.taicheng.keeva.savedState",
  ]
end

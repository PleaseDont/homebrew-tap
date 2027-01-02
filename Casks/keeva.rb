cask "keeva" do
  version "1.2.5"
  sha256 "29c0596f8f1d98e76c2443b6825f6c84743d67145659016476904e983ebd0f2a"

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

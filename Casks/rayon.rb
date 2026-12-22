cask "rayon" do
  version "3.2"
  sha256 "0487c15d918620b424488ec3c8594012ee0fc116049ebd214f77e7aeda47d0d3"

  url "https://github.com/mizorewww/Rayon/releases/download/v#{version}/Rayon-#{version}.dmg"
  name "Rayon"
  desc "SSH terminal, SFTP and server monitor built on Ghostty"
  homepage "https://github.com/mizorewww/Rayon"

  conflicts_with cask: "rayon@nightly"
  depends_on macos: :sequoia

  app "Rayon.app"

  zap trash: [
    "~/Library/Application Support/me.mizorewww.rayon",
    "~/Library/Caches/me.mizorewww.rayon",
    "~/Library/HTTPStorages/me.mizorewww.rayon",
    "~/Library/Preferences/me.mizorewww.rayon.plist",
    "~/Library/Saved Application State/me.mizorewww.rayon.savedState",
  ]
end

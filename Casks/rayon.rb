cask "rayon" do
  version "3.0"
  sha256 "768a66d7b64930b0ff702557c4472b77c6c2d31f2edfd20457365327d7461671"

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

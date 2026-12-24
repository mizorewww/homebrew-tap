cask "rayon" do
  version "3.2.1"
  sha256 "80843116d80d5ba2d7f8355d9b8986b17e434903160e2f10170d48b5de2ff414"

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

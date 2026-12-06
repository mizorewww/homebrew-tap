cask "rayon@nightly" do
  version "3.1-nightly.20261206.714a274"
  sha256 "c6a733773273a08202fac18830f46154feee48f354caaa0b54be8835072f9648"

  url "https://github.com/mizorewww/Rayon/releases/download/nightly/Rayon-#{version}.dmg"
  name "Rayon"
  desc "SSH terminal, SFTP and server monitor built on Ghostty"
  homepage "https://github.com/mizorewww/Rayon"

  livecheck do
    skip "Prerelease channel"
  end

  conflicts_with cask: "rayon"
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

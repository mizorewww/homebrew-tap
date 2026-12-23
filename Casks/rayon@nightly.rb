cask "rayon@nightly" do
  version "3.2-nightly.20261223.784a0f7"
  sha256 "8f700e7ec79cad021455d214b3f65d22b68570ab15441b882ea2493ff9a8bb74"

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

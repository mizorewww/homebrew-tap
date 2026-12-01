cask "rayon@nightly" do
  version "3.1-nightly.20261201.c652622"
  sha256 "55c577adaf50b0b7194215505402351f88e71aaa7c30a5e7325e545965901a5f"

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

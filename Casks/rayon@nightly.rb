cask "rayon@nightly" do
  version "3.2-nightly.20261223.51da6a6"
  sha256 "651e3c5a54622d35f0a93fcd77f20a7c8d4e06a4cba63ec04958b1f269c4d78c"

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

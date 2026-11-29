cask "rayon@nightly" do
  version "3.1-nightly.20261129.c39ac18"
  sha256 "ae4fc9e85ca20d6ea424e6a6f6f95c2fda0dc65381ac0006e14dfd389590dae4"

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

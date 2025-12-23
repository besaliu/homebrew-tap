cask "slouch-ghost" do
  version "0.1.2"
  sha256 "c82a30851d06c3d034b1db87c3a587e4b8b9ee866888e05b96e16bdddb87e7c0"

  url "https://github.com/besaliu/Slouch/releases/download/v#{version}/Slouch.Ghost_#{version}_aarch64.dmg"
  name "Slouch Ghost"
  desc "Privacy-first posture monitor with on-device AI"
  homepage "https://github.com/besaliu/Slouch"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Slouch Ghost.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Slouch Ghost.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/com.benliu.slouch-ghost",
    "~/Library/Preferences/com.benliu.slouch-ghost.plist",
    "~/Library/Caches/com.benliu.slouch-ghost",
  ]
end

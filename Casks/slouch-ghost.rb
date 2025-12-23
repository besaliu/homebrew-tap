cask "slouch-ghost" do
  version "0.1.1"
  sha256 "4dd39bff1b5d99aea452eab092578c618f693f6be575e160cf60d1406468e201"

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

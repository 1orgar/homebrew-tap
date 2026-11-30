cask "amr" do
  version "3.0.0"
  sha256 "73992812847d5c2e18cd7eb65b6a6049435a365b0f8dc224c85fe5ed76b9eecd"

  url "https://github.com/1orgar/amr/releases/download/v#{version}/AMR-Universal.dmg"
  name "AMR — Audio & Music Remote"
  name "Audio & Music Remote"
  name "AMR"
  desc "Bit-perfect audio server, 64-bit DSP, and OLED remote for Apple Music"
  homepage "https://amraudio.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Audio & Music Remote.app"

  uninstall quit: "org.ksholokhov.amr.mac"

  zap trash: [
    "~/Library/Application Support/AppleMusicRemoteMac",
    "~/Library/Caches/com.kirill.AppleMusicRemoteMac",
    "~/Library/Caches/org.ksholokhov.amr.mac",
    "~/Library/Preferences/org.ksholokhov.amr.mac.plist",
  ]
end

cask "amr" do
  version "3.1.2"
  sha256 "90e16d99a5808680ff9166e69847918b147c87a63e2ee449e087d8f4f7417ab1"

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
    "~/Library/Application Support/AMR",
    "~/Library/Caches/org.ksholokhov.amr.mac",
    "~/Library/Logs/AMR",
    "~/Library/Preferences/org.ksholokhov.amr.mac.plist",
  ]
end

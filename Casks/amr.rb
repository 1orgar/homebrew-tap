cask "amr" do
  version "3.0.1"
  sha256 "d6e61d2c3d768a895c473a6303127259f486dc3a12e92443ec652c918fb6fc2b"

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

cask "amr" do
  version "3.1.3"
  sha256 "b1f30e6bdc1f726c9fad6a98fcbdcab75bc3d80517595d51589ed7f0653d6843"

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

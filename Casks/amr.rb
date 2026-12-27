cask "amr" do
  version "3.1.1"
  sha256 "ee0f36d3dd521e04a75e540bb11a90f82b908fef47c2adf55b19ddb28764f87d"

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

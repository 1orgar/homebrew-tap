cask "amr" do
  version "3.1.0"
  sha256 "251763f0f040b57f36d69ba5660b4cb2276dcfde4c12f3d7cfc40299558bfb7a"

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

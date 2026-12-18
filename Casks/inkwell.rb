cask "inkwell" do
  version "0.2.2"
  sha256 "06a52853f9af4fcdf32f0a2764405377ccf8de336afd63d72238a6d99b83a833"

  url "https://github.com/devrahulbanjara/inkwell/releases/download/v#{version}/Inkwell-#{version}.dmg",
      verified: "github.com/devrahulbanjara/inkwell/"
  name "Inkwell"
  desc "Menu bar app that fixes, rewrites or answers text in any app via triggers"
  homepage "https://inkwell.rahuldevbanjara.com.np"

  depends_on macos: :sonoma

  app "Inkwell.app"

  caveats <<~EOS
    Inkwell is ad-hoc signed (not notarized). On first launch macOS may block it:
      System Settings → Privacy & Security → "Open Anyway".
    Then allow Inkwell under Privacy & Security → Accessibility.
  EOS

  zap trash: [
    "~/Library/Application Support/Inkwell",
    "~/Library/Preferences/io.github.inkwell.plist",
  ]
end

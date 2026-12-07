cask "quantum-guard" do
  version "0.3.5"
  sha256 "725b4dec2cb294e692e1266139a5dfb8467a9c42b609646f924d9f5f743e640d"

  url "https://github.com/gabeperez/quantum-guard/releases/download/v#{version}/Quantum-Guard-#{version}.dmg"
  name "Quantum Guard"
  desc "Find and fix post-quantum cryptography gaps"
  homepage "https://gabeperez.github.io/quantum-guard/"

  livecheck do
    url "https://github.com/gabeperez/quantum-guard/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Quantum Guard.app"
  binary "#{appdir}/Quantum Guard.app/Contents/Helpers/qguard"

  uninstall quit: "com.gabeperez.pqguard"

  # Backups and undo records in ~/Library/Application Support/PQ Guard are kept on purpose:
  # they're what restores your original files.
  zap trash: [
    "~/Library/Caches/com.gabeperez.pqguard",
    "~/Library/HTTPStorages/com.gabeperez.pqguard",
    "~/Library/Preferences/com.gabeperez.pqguard.plist",
  ]

  caveats <<~EOS
    To revert Quantum Guard's changes, use Undo in the app (or `qguard undo <rule>`)
    before uninstalling. Backups stay in ~/Library/Application Support/PQ Guard.
  EOS
end

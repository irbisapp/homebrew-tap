cask "nokto" do
  version "0.2.0"
  sha256 "be319520ddf724a6efca6c82a14fbedaad83cc35ad1073f7b7af7910db3216e5"

  url "https://github.com/nokto-app/nokto/releases/download/v#{version}/Nokto-#{version}.dmg"
  name "Nokto"
  desc "Terminal where anything you point at becomes its own coding agent"
  homepage "https://noktoterm.xyz/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Nokto.app"

  zap trash: [
    "~/Library/Application Support/dev.rithik.nokto.native",
    "~/Library/Caches/dev.rithik.nokto.native",
    "~/Library/HTTPStorages/dev.rithik.nokto.native",
    "~/Library/Preferences/dev.rithik.nokto.native.plist",
  ]

  caveats <<~EOS
    Nokto is not signed with an Apple Developer account yet, so macOS blocks it the first time.
    Open it once, then go to System Settings, Privacy & Security, and press Open Anyway.
  EOS
end

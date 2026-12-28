cask "nokto" do
  version "0.3.0"
  sha256 "0ff854c2b5dfb9405102a74809a92b2329a72e6592743578939a63dbd44d3ee1"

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

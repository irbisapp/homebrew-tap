cask "nokto" do
  version "0.8.0"
  sha256 "44437b1b4cf38d996c8d74c6778bcab943aa65c5e4fc7ce69690def37557b437"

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

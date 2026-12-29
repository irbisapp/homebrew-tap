cask "nokto" do
  version "0.7.0"
  sha256 "ebad67e17a1b24231bf2016272f6402e12a573f9c24e70d73a69c6d4383b174e"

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

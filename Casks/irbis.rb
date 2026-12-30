cask "irbis" do
  version "0.12.0"
  sha256 "006d1d823459792474f83154f185b97868c07e3ee2371e14cb7e247eca701d8b"

  url "https://github.com/irbisapp/irbis/releases/download/v#{version}/Irbis-#{version}.dmg"
  name "Irbis"
  desc "Terminal where anything you point at becomes its own coding agent"
  homepage "https://onirbis.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Irbis.app"

  zap trash: [
    "~/Library/Application Support/dev.rithik.nokto.native",
    "~/Library/Caches/dev.rithik.nokto.native",
    "~/Library/HTTPStorages/dev.rithik.nokto.native",
    "~/Library/Preferences/dev.rithik.nokto.native.plist",
  ]

  caveats <<~EOS
    Irbis is not signed with an Apple Developer account yet, so macOS blocks it the first time.
    Open it once, then go to System Settings, Privacy & Security, and press Open Anyway.
  EOS
end

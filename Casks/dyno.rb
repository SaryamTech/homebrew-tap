cask "dyno" do
  version "1.1.0"
  sha256 "5ca6af856de58dcc24c4eedd1a86fde285748feae6fab8459aefea6ced5559bd"

  url "https://github.com/SaryamTech/Dyno/releases/download/v#{version}/Dyno-#{version}-AppleSilicon.dmg"
  name "Dyno"
  desc "Dynamic Island and keyboard launcher in one native macOS app"
  homepage "https://github.com/SaryamTech/Dyno"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Dyno.app"

  zap trash: [
    "~/Library/Application Support/Dyno",
    "~/Library/Application Support/com.Saryam.Dyno.shortcuts",
    "~/Library/Preferences/com.Saryam.Dyno.plist",
  ]
end

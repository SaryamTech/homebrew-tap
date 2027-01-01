cask "dyno" do
  version "1.2.1"
  sha256 "ec6bc8f99a188f437c744c32593da2ee7545969a015602d12f3770ff8130c13c"

  url "https://github.com/SaryamTech/Dyno/releases/download/v#{version}/Dyno-#{version}-AppleSilicon.dmg"
  name "Dyno"
  desc "Dynamic Island, keyboard launcher, offline file workbench, and local MCP server for macOS"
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

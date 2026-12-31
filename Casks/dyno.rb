cask "dyno" do
  version "1.2.0"
  sha256 "a03462eb7046ca68531882a6e59001249a863525104c70ecf1f976b6e512989d"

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

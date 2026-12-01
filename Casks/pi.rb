cask "pi" do
  arch arm: "arm64", intel: "x64"

  version "0.24.0"
  sha256 arm:   "d2988f9b4d57c7945e802d21c37bc2cc938c488a71bec4eeee5809a71f1091e5",
         intel: "aa1c36f5a4db01b3b40c7166111717ef376f52bf7820719dfdeacad50297937d"

  url "https://github.com/vastsa/PI-Desktop/releases/download/v#{version}/PI-Desktop-#{version}-#{arch}.dmg"
  name "PI-Desktop"
  desc "Local-first AI coding agent desktop"
  homepage "https://github.com/vastsa/PI-Desktop"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "PI-Desktop.app"

  uninstall quit: "net.aiuo.pi-desktop"
end

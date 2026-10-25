cask "pi" do
  arch arm: "arm64", intel: "x64"

  version "0.21.0"
  sha256 arm:   "58bcbca5ccfce546ab725821bcd8f5a561cf1c2065f1bae4b180d33988053e16",
         intel: "1144476f6bc5f316faf513bbfc71ba1ef5c062c12dd316a85798cef76ff2f432"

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

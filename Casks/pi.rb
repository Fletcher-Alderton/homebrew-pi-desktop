cask "pi" do
  arch arm: "arm64", intel: "x64"

  version "0.25.1"
  sha256 arm:   "572b7e4947e61fc2e5e46eefb55c8244d332afe4def4244f49971a540ca8d231",
         intel: "83a70d230e5df1e6eb22f23fae55a77bd50b61af61f9328a6628b52405cb85c2"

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

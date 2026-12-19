cask "pi" do
  arch arm: "arm64", intel: "x64"

  version "0.25.0"
  sha256 arm:   "39e01583d1def124a8feb5a30282021d33d720264ea0d93f535d21641361dc6d",
         intel: "139bba5413afdb5684ca29ef5ad9f2450766e68c98403e8d6d7fc2cd7ffd8e68"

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

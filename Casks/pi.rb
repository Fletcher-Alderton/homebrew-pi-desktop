cask "pi" do
  arch arm: "arm64", intel: "x64"

  version "0.23.0"
  sha256 arm:   "839c503362dd74833894337afbd1490db3fd6a2a57ced31069c67130c70be26f",
         intel: "aeeb6f4201dfdc4c715fd2ec357de9208454a5fe0fe805ae655c590b75b59c8d"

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

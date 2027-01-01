cask "tuclaw" do
  version "0.8.0"
  sha256 "611b8bc58ea9bea69f49eee4418546eb60bb8e380f713d66eb5031735cd9028a"

  url "https://github.com/pkarpovich/tuclaw-desktop/releases/download/v#{version}/Tuclaw-arm64-#{version}.zip"
  name "Tuclaw"
  desc "Desktop client for the tuclaw agent daemon"
  homepage "https://github.com/pkarpovich/tuclaw-desktop"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Tuclaw.app"

  zap trash: [
    "~/Library/Application Support/tuclaw-desktop",
    "~/Library/Caches/tuclaw-desktop",
  ]
end

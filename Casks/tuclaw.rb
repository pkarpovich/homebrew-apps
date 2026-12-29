cask "tuclaw" do
  version "0.6.0"
  sha256 "cd4037099cf998f6bacce37c3e0b644332d1fd20d97cc1e4248b69c16eee368c"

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

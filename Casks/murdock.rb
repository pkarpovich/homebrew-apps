cask "murdock" do
  version "0.1.0"
  sha256 "411d1a5a70522aa13f44e15ced08a249a36bf58409f0aae24165829d48f72c02"

  url "https://github.com/pkarpovich/murdock/releases/download/v#{version}/Murdock-arm64-#{version}.zip"
  name "murdock"
  desc "Daemon that turns recordings into text with local models"
  homepage "https://github.com/pkarpovich/murdock"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on formula: ["ffmpeg", "uv"]
  depends_on macos: :sonoma

  app "Murdock.app"
  binary "#{appdir}/Murdock.app/Contents/MacOS/murdock"

  # No uninstall stanza: it would also stop the agent on each upgrade, and a cask cannot start it again.

  zap launchctl: "dev.pkarpovich.murdock",
      trash:     [
        "~/.config/murdock",
        "~/Library/Application Support/murdock",
        "~/Library/LaunchAgents/dev.pkarpovich.murdock.plist",
        "~/Library/Logs/murdock",
      ]

  caveats <<~EOS
    Write ~/.config/murdock/config.toml first:
      https://github.com/pkarpovich/murdock#configuration

    Then run this command, now and after each upgrade:
      murdock install

    It installs the workers, downloads the models and starts the LaunchAgent.
    The first time it downloads several gigabytes.

    Before you remove the cask, run:
      murdock uninstall
  EOS
end

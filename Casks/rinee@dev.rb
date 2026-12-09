cask "rinee@dev" do
  version "0.3.1-dev"
  sha256 "11badb893a59a8ed70ba0f2049fa3b7491b7690a61221b121ef3d8276985aa7d"

  url "https://github.com/w3lt/rinee/releases/download/v#{version}/rinee-aarch64-apple-darwin.tar.gz"
  name "rinee"
  desc "Rin onee-sama is the only thing you need"
  homepage "https://w3lt.github.io/rinee/"
  conflicts_with cask: "rinee"

  depends_on arch: :arm64
  depends_on :macos

  # The app updates itself; Homebrew leaves it to.
  auto_updates true

  app "rinee.app"

  # The app is signed ad hoc, not notarised, so macOS won't open it quarantined.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/rinee.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.w3lt.rinee",
    "~/Library/Caches/com.w3lt.rinee",
    "~/Library/Preferences/com.w3lt.rinee.plist",
    "~/Library/Saved Application State/com.w3lt.rinee.savedState",
    "~/Library/WebKit/com.w3lt.rinee",
  ]
end

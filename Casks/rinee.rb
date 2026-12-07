cask "rinee" do
  version "0.2.3"
  sha256 "d4237a9f7580cf1b3088c3066ce7b0b8a320dc265123ca5aec64a12bee29f3c1"

  url "https://github.com/w3lt/rinee/releases/download/v#{version}/rinee-aarch64-apple-darwin.tar.gz"
  name "rinee"
  desc "Live-preview Rin editor with beautiful PDF export"
  homepage "https://github.com/w3lt/rinee"

  depends_on arch: :arm64
  depends_on :macos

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

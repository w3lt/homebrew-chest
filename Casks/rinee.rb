cask "rinee" do
  version "0.1.3"
  sha256 "5106c357db8c52f76fe33041bc689572277d570d0592449448041ccad6e9f9e1"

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

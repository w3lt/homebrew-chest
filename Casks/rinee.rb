cask "rinee" do
  version "0.2.1"
  sha256 "9f4124b6884016d27916f0004fe85a53b61d00ae2521755ff4701b16a76b466f"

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

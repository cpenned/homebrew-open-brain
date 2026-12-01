cask "open-brain" do
  version "2026.12.01.1652"
  sha256 "f957da3c6d55650b3831c09c0ae5f9a57a8f917d6083c27b2d6e99969970eae8"

  url "https://github.com/cpenned/homebrew-open-brain/releases/download/v#{version}/Open-Brain-#{version}.zip"
  name "Open Brain"
  desc "Native Mac app for Open Brain"
  homepage "https://github.com/cpenned/homebrew-open-brain"

  depends_on macos: :tahoe

  app "Open Brain.app"

  uninstall quit: "com.openbrain.mac"

  zap trash: [
    "~/Library/Application Support/Open Brain",
    "~/Library/Application Support/OpenBrain",
    "~/Library/Caches/BookCovers",
    "~/Library/Caches/com.openbrain.mac",
    "~/Library/Preferences/com.openbrain.mac.plist",
  ]
end

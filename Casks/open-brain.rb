cask "open-brain" do
  version "2026.12.01.1536"
  sha256 "c8b9d6791bb82894c4a6f59683c8ca4e8252a07bc83684e19ecbbb0187d429e1"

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

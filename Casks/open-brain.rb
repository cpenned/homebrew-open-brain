cask "open-brain" do
  version "2026.12.01.1417"
  sha256 "97e53ec1f1c4e67b364e801f89f1e0dcebf4af63c0efd39a4cd6a9d69f01fec5"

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

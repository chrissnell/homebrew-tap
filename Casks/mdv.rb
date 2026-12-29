cask "mdv" do
  version "0.1.0"
  sha256 "e797a99781af1725bf9b69a94f5279f34c389b40783dffe6394d12f472c7c2c8"

  url "https://github.com/chrissnell/mdv/releases/download/v#{version}/mdv-#{version}.zip"
  name "mdv"
  desc "Markdown viewer"
  homepage "https://github.com/chrissnell/mdv"

  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "mdv.app"
  binary "#{appdir}/mdv.app/Contents/Resources/bin/mdv"

  uninstall quit: "dev.mdv.app"

  zap trash: [
    "~/.config/mdv",
    "~/Library/Preferences/dev.mdv.app.plist",
  ]
end

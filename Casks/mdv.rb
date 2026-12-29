cask "mdv" do
  version "0.2.0"
  sha256 "de3883c0e2d381b2d77ed7da8247c876cde855a03470724c07ec0c975567b031"

  url "https://github.com/chrissnell/mdv/releases/download/v#{version}/mdv-#{version}.zip"
  name "mdv"
  desc "Markdown viewer"
  homepage "https://github.com/chrissnell/mdv"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "mdv.app"
  binary "#{appdir}/mdv.app/Contents/Resources/bin/mdv"

  uninstall quit: "dev.mdv.app"

  zap trash: [
    "~/.config/mdv",
    "~/Library/Preferences/dev.mdv.app.plist",
  ]
end

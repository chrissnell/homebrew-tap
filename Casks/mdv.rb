cask "mdv" do
  version "0.1.1"
  sha256 "dc28386b44e7e3fcebe2a19a9dd8b1c6dcb91a5a937c2bfd4264b8c4986c52c5"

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

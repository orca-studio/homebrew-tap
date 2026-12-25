cask "orca-preview" do
  version "0.1.0"
  sha256 "7d0a676b663029391bc7c238f03ebb1d03ecf110c24b0c313ddff453f6e220b0"

  url "https://github.com/orca-studio/orca-preview/releases/download/v#{version}/Orca-Preview.dmg"
  name "Orca Preview"
  desc "Menu bar file previewer with Quick Look extension"
  homepage "https://github.com/orca-studio/orca-preview"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Orca Preview.app"
  binary "#{appdir}/Orca Preview.app/Contents/Helpers/orca-preview"

  uninstall quit: [
    "orca-studio.preview",
    "orca-studio.preview.finder",
  ]

  zap trash: [
    "~/Library/Application Scripts/orca-studio.preview",
    "~/Library/Application Scripts/orca-studio.preview.quicklook",
    "~/Library/Containers/orca-studio.preview",
    "~/Library/Containers/orca-studio.preview.quicklook",
  ]
end

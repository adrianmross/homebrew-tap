cask "rejig" do
  version "0.2.0"
  sha256 "916accf2e4d130f128e665f6eae92349bc1076b6041d43e36186e652001ee50b"

  url "https://github.com/adrianmross/rejig/releases/download/v#{version}/Rejig.zip"
  name "Rejig"
  desc "Tiling window manager built on native Spaces"
  homepage "https://github.com/adrianmross/rejig"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Rejig.app"
  binary "#{appdir}/Rejig.app/Contents/MacOS/rejig"

  zap trash: [
    "~/.config/rejig",
    "~/Library/Application Support/rejig",
  ]
end

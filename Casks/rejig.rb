cask "rejig" do
  version "0.4.1"
  sha256 "1c5360f7a043c483f615c457ea856372b2f039918ee0300cad5f7059b09815c7"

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

cask "rejig" do
  version "0.3.0"
  sha256 "770efa48288a21e5ef256bae967666ff118668ceecb7316b7ab9360d58d5f419"

  url "https://github.com/adrianmross/rejig/releases/download/v#{version}/Rejig.zip"
  name "Rejig"
  desc "Tiling window manager built on native Spaces"
  homepage "https://github.com/adrianmross/rejig"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Rejig.app"
  binary "#{appdir}/Rejig.app/Contents/MacOS/rejig"

  zap trash: [
    "~/.config/rejig",
    "~/Library/Application Support/rejig",
  ]
end

# version/sha256 are written by wesleyel/flowie on each release, release candidates included
# (the newest version only); see docs/release-automation.md.
cask "flowie" do
  version "1.1.9"
  sha256 "894dd250acc7bf153ac91a2c991a07dbd86cb43b2b4d7ad96118b8112a1c65d0"

  url "https://github.com/wesleyel/flowie/releases/download/v#{version}/Flowie-#{version}-macos.zip"
  name "Flowie"
  desc "Keyboard-first outliner with zoomable bullets, math and local storage"
  homepage "https://wesleyel.github.io/flowie/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Flowie.app"

  zap trash: [
    "~/Library/Application Support/Flowie",
    "~/Library/Saved Application State/flowie.spokey.cn.savedState",
  ]

  caveats <<~EOS
    This is the open-source build: unsandboxed, with its outline in
    ~/Library/Application Support/Flowie. The Mac App Store version installs to the
    same /Applications/Flowie.app, so keep only one of them.
  EOS
end

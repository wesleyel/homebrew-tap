# version/sha256 are written by wesleyel/flowie on each release, release candidates included
# (the newest version only); see docs/release-automation.md.
cask "flowie" do
  version "1.2.1"
  sha256 "b92473e98af4e07120179cafb9a079062d7195ae38ba777b6c4d601eb3ab91a1"

  url "https://github.com/wesleyel/flowie/releases/download/v#{version}/Flowie-#{version}-macos.zip"
  name "Flowie"
  desc "Keyboard-first outliner with zoomable bullets, math and local storage"
  homepage "https://flowie.org/"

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

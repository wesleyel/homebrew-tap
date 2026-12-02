# version/sha256 are written by wesleyel/flowie on each release, release candidates included
# (the newest version only); see docs/release-automation.md.
cask "flowie" do
  version "1.1.4"
  sha256 "233ca87daacf857b8e22d0347e07719ab84e02e5500718edb7eb4235139a37e8"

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

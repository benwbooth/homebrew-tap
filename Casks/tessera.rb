# Homebrew cask template; the Release workflow fills it in and pushes it to
# the homebrew-tap repository as Casks/tessera.rb.
cask "tessera" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.1"
  sha256 arm:   "d043c073e9fb0497c0a3b3e5a5cf2e944e2bc183c59ddb8d483c2bf573e63577",
         intel: "b163872e7c6a743f8ed5f7b900db8f47a6c0029325ea035252f44882d00207f2"

  url "https://github.com/benwbooth/tessera/releases/download/v0.3.1/Tessera-#{version}-macos-#{arch}.dmg"
  name "Tessera"
  desc "A terminal in the spirit of iTerm2"
  homepage "https://github.com/benwbooth/tessera"

  depends_on macos: ">= :ventura"

  app "Tessera.app"

  # The app is signed ad hoc, not notarized: let macOS open it.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Tessera.app"]
  end

  zap trash: [
    "~/.config/tessera",
    "~/.local/state/tessera",
  ]
end

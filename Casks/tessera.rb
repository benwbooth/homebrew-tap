# Homebrew cask template; the Release workflow fills it in and pushes it to
# the homebrew-tap repository as Casks/tessera.rb.
cask "tessera" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.0"
  sha256 arm:   "c50f2de58af85c50546074f5cfd39cfab4c4c5149cab5da78d45922c68714330",
         intel: "b63dca4cc99cd9dc8d1441135fc8a1160a1d301f7992516cfde90a5f8804a47e"

  url "https://github.com/benwbooth/tessera/releases/download/v0.1.0/Tessera-#{version}-macos-#{arch}.dmg"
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

# Homebrew cask template; the Release workflow fills it in and pushes it to
# the homebrew-tap repository as Casks/tessera.rb.
cask "tessera" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.3"
  sha256 arm:   "c01b5adf3bf31beec83fe901acc9bdfaa28cf7a92663525913dc1ed257b3a126",
         intel: "4fb091467eca2d41b7eb25045f661b8763c16f245b712737aed12fac1dd6ec4c"

  url "https://github.com/benwbooth/tessera/releases/download/v0.4.3/Tessera-#{version}-macos-#{arch}.dmg"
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

# Homebrew cask template; the Release workflow fills it in and pushes it to
# the homebrew-tap repository as Casks/tessera.rb.
cask "tessera" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.2"
  sha256 arm:   "44c38ec5dbf330761c484410214d0c1a9499272c9021a864ad69f5ac38435da0",
         intel: "5fd8def66af2284be1b8127e2a41f836fd6f9fabaee679dae0520a9157f21665"

  url "https://github.com/benwbooth/tessera/releases/download/v0.2.2/Tessera-#{version}-macos-#{arch}.dmg"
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

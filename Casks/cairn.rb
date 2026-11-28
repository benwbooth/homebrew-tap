# Homebrew cask template; the Release workflow fills it in and pushes it to
# the homebrew-tap repository as Casks/cairn.rb.
cask "cairn" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.0"
  sha256 arm:   "b37649b164a65ad82cc221e17d90447c494c0412cb1120af61c29abc0f679063",
         intel: "2f877292e256976642b8ba0ae0400adcd47da2cc4d1faa1110f436a339fffce7"

  url "https://github.com/benwbooth/cairn/releases/download/v0.1.0/Cairn-#{version}-macos-#{arch}.dmg"
  name "Cairn"
  desc "Encrypted restic, rclone, and Btrfs backup & snapshot manager"
  homepage "https://github.com/benwbooth/cairn"

  depends_on macos: ">= :ventura"

  app "Cairn.app"
  binary "#{appdir}/Cairn.app/Contents/MacOS/cairn"
  binary "#{appdir}/Cairn.app/Contents/MacOS/cairn-cli"

  # The app is signed ad hoc, not notarized: let macOS open it.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Cairn.app"]
  end

  zap trash: [
    "~/Library/Application Support/cairn",
    "~/.config/cairn",
    "~/.local/state/cairn",
  ]
end

# Homebrew cask template; the Release workflow fills it in and pushes it to
# the homebrew-tap repository as Casks/almanac.rb.
cask "almanac" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.0"
  sha256 arm:   "6818b9f6eebd56e19753b3bb03058cddabb29a9b4195bbc3f458392752e61b8e",
         intel: "6051f4420499afdf7d904e4dd76b6a793ffac76a23b5654140630e2ce363b819"

  url "https://github.com/benwbooth/almanac/releases/download/v0.2.0/Almanac-#{version}-macos-#{arch}.dmg"
  name "Almanac"
  desc "Mail, Calendar and Contacts in one app"
  homepage "https://github.com/benwbooth/almanac"

  depends_on macos: ">= :ventura"

  app "Almanac.app"

  # The app is signed ad hoc, not notarized: let macOS open it.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Almanac.app"]
  end

  zap trash: [
    "~/Library/Application Support/Almanac",
    "~/Library/Preferences/com.craft-anything.Almanac.plist",
  ]
end

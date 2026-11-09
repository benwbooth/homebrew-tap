cask "almanac" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.0"
  sha256 arm:   "427e254dff1de491a7ecf6473179e73a1249b3dccc3147c8f686a64ea169fc19",
         intel: "a5a25b324f30ff81828fd355d507c4c312c572787006b02848e47cd6e24445bd"

  url "https://github.com/benwbooth/almanac/releases/download/v0.1.0/Almanac-#{version}-macos-#{arch}.dmg"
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

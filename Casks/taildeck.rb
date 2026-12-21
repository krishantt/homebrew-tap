cask "taildeck" do
  version "0.1.1"
  sha256 "6e66f35bc76fd3e38271708834921b586fecac6e8139120baf07b7832653c7c0"

  url "https://github.com/krishantt/taildeck/releases/download/v#{version}/TailDeck-#{version}.pkg"
  name "TailDeck"
  desc "Menu bar client for simultaneous Tailscale and Headscale connections"
  homepage "https://github.com/krishantt/taildeck"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  pkg "TailDeck-#{version}.pkg"

  uninstall quit:   "local.taildeck.app",
            script: {
              executable: "/Library/PrivilegedHelperTools/local.taildeck.uninstall",
              sudo:       true,
            }

  caveats <<~EOS
    TailDeck installs a privileged routing helper for the current Mac user.
    This release is not notarized. Quit TailDeck before upgrading.
    Uninstalling preserves local profiles and keys in ~/.taildeck.
  EOS
end

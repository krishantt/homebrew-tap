cask "taildeck" do
  version "0.1.0"
  sha256 "ee22f997a88b75871a38f881b02dd53ea0ad7b6ffcb1c4fce454a485d1b389b1"

  url "https://github.com/krishantt/taildeck/releases/download/v#{version}/TailDeck-#{version}.pkg"
  name "TailDeck"
  desc "Menu bar client for simultaneous Tailscale and Headscale connections"
  homepage "https://github.com/krishantt/taildeck"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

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

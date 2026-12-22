cask "taildeck" do
  version "0.2.0"
  sha256 "b7846c2c59824f9e8d4c155f05668f7196a6dec625a0b432fc9fdd13e342e115"

  url "https://github.com/krishantt/taildeck/releases/download/v#{version}/TailDeck-#{version}.pkg"
  name "TailDeck"
  desc "Menu bar client for simultaneous Tailscale and Headscale connections"
  homepage "https://github.com/krishantt/taildeck"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  pkg "TailDeck-#{version}.pkg"

  uninstall quit:   "np.com.krishant.taildeck",
            script: {
              executable: "/Library/PrivilegedHelperTools/np.com.krishant.taildeck.uninstall",
              sudo:       true,
            }

  caveats <<~EOS
    TailDeck installs a privileged routing helper for the current Mac user.
    This release is not notarized. Quit TailDeck before upgrading.
    Uninstalling preserves local profiles and keys in ~/.taildeck.
  EOS
end

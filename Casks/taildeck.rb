cask "taildeck" do
  version "0.4.0"
  sha256 "111c0ddbd051bd592974bad1c95774dca3c2a2baf9d8faee2325479f4de7428d"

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

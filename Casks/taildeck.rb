cask "taildeck" do
  version "0.4.1"
  sha256 "7aba7287cf1914e45e7dc007c9b993b0eca9503657e6440ae454f7bbeef3be46"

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

class Occ < Formula
  desc "Command-line tool and node for Office Cockpit"
  homepage "https://github.com/kairelio-hq/occ-releases"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.14.1/occ-0.14.1-aarch64-apple-darwin.tar.gz"
      sha256 "5b0f053b2ecc620904bf1638acdec6ddb4b5a29d198934c77625f2d3999eccc8"
    end
    on_intel do
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.14.1/occ-0.14.1-x86_64-apple-darwin.tar.gz"
      sha256 "7cf71601b9ece5a2f887f55c3b0249fa99d3699cb04f198d18762a334b460401"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.14.1/occ-0.14.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8f18ec70616bbc2f1470d49a33a1849b404bf8ad9913280ae1878f4496754857"
    end
    on_intel do
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.14.1/occ-0.14.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d275a2da5caf940e3d4707893510a79a7f555619bb675424e949c997e3cce980"
    end
  end

  def install
    bin.install "occ"
  end

  def caveats
    <<~EOS
      To make this machine an Office Cockpit node:
        occ register https://cockpit.kairelio.com
      That installs the node as a login service, "Office Cockpit Node" (a LaunchAgent on macOS,
      a systemd --user unit on Linux), run through #{HOMEBREW_PREFIX}/bin/occ so `brew upgrade occ` reaches it
      at its next restart. Manage it with `occ node service install|uninstall|status|logs`.
      Do not also run the node with `brew services`: two nodes for one config exclude each other.
    EOS
  end

  test do
    assert_equal "occ #{version}", shell_output("#{bin}/occ --version").strip
    assert_match "usage:", shell_output("#{bin}/occ help 2>&1", 2)
  end
end

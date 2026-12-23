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
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.14.3/occ-0.14.3-aarch64-apple-darwin.tar.gz"
      sha256 "9d7b9a52d3c6840275e697a99a0839f18b3f851a47601e9bec82aea68e55a8ce"
    end
    on_intel do
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.14.3/occ-0.14.3-x86_64-apple-darwin.tar.gz"
      sha256 "d0590d7341549a5ce57ff9b7f42cc0800c12c3392360cef76b96c6fb1eba0039"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.14.3/occ-0.14.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2fc9a0bc371fb4f7dcfbab900be4b6825a28e004c040172f739f6d5c6f12b1e1"
    end
    on_intel do
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.14.3/occ-0.14.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1bdb210d5070eb356b726e0e0b639862621a31e3fc8f02f0aaa7a1e94679ea08"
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

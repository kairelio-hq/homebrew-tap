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
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.11.1/occ-0.11.1-aarch64-apple-darwin.tar.gz"
      sha256 "56816cdcbdd883feef73d7f4ff416073d398704dcbacb672df958746bd0eaaca"
    end
    on_intel do
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.11.1/occ-0.11.1-x86_64-apple-darwin.tar.gz"
      sha256 "4c7f9f8cba359527729bc222c7dc116cd225667dc8fe001cd63ec1c64c717756"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.11.1/occ-0.11.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "10cc32671b9d44fe1057085d2472a0fa88ab68faa7f69b11c4fe8efe3341baad"
    end
    on_intel do
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.11.1/occ-0.11.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "532afbb402bd25fe32b52a68eb740676c25deb6447903cdc1a992cb130d99f07"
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

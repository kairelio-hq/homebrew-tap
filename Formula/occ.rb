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
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.11.2/occ-0.11.2-aarch64-apple-darwin.tar.gz"
      sha256 "5bf65a73fa5569b117bc8a09e4cc0b5cd1ecb92b67cfb913e92079269a65f6ed"
    end
    on_intel do
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.11.2/occ-0.11.2-x86_64-apple-darwin.tar.gz"
      sha256 "97aab67972c598181a3cc1f74de7575765445a6e12dd26565f840653f203ed06"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.11.2/occ-0.11.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9f334c09d238bcb88e4c2990cd07037b079a1ecc0c1f13d8cefbba5939ea9e09"
    end
    on_intel do
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.11.2/occ-0.11.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d4b5e36d3168734a899d7403e8562e812451956aff102a6b83d7277eb607f14b"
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

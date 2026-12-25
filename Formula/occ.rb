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
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.14.6/occ-0.14.6-aarch64-apple-darwin.tar.gz"
      sha256 "0be9dc9fd72669cdd78b39a5090e780e9ffd5c1d498898e3784dc8a381ebba81"
    end
    on_intel do
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.14.6/occ-0.14.6-x86_64-apple-darwin.tar.gz"
      sha256 "97624597ba90b34c5316a5a63266d5192cc25927f3d84797b0cba2ab5e17b49b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.14.6/occ-0.14.6-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e23469e0db649986a025f472d9049a1756f7d062564e98bf19d8fd51dc25b699"
    end
    on_intel do
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.14.6/occ-0.14.6-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e1a14ea2299f15812060240a76cc6373d6c0a430615196d76db7adaebe1a535d"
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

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
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.12.0/occ-0.12.0-aarch64-apple-darwin.tar.gz"
      sha256 "4f270b81c1fa85362ac8b7a5f555879d95e8426480a0d5fd96e0055d3b44d401"
    end
    on_intel do
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.12.0/occ-0.12.0-x86_64-apple-darwin.tar.gz"
      sha256 "da35549df5f74e46e0ad71f5e85ac6f4c9e2325bdc8be62377bc54a5a63e1bd1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.12.0/occ-0.12.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cd54a19d1982b68b71dff3c2af6ee3934ddf1357acf13c60dd461f3ef2b5ee59"
    end
    on_intel do
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.12.0/occ-0.12.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "df4bc701844b40d5c27d61d74001a7f39ca557373e0acaff1624669c7aa09e99"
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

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
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.14.0/occ-0.14.0-aarch64-apple-darwin.tar.gz"
      sha256 "108643b066673c1c48d0f4b81b10e5b54fd82cfe73f10a4dc510fceb4ec4301e"
    end
    on_intel do
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.14.0/occ-0.14.0-x86_64-apple-darwin.tar.gz"
      sha256 "82d0ae7c70ce4a88964fb774a740995a06abf69225dc6de0729b7b39b4cafa6c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.14.0/occ-0.14.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "35c0bc890c72e34deee1ad1b9372108d398ce34aeae233f224c98e6c5c4374b2"
    end
    on_intel do
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.14.0/occ-0.14.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8a677d97cdc9cc61c69fe05114d64848d4f3c522663023a1311b4c1b28a84a93"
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

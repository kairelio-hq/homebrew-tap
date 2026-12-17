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
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.13.0/occ-0.13.0-aarch64-apple-darwin.tar.gz"
      sha256 "3dfaa505dae948686fb6ec0286aecd677623cbaf10bbe587d3e2481455824fc9"
    end
    on_intel do
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.13.0/occ-0.13.0-x86_64-apple-darwin.tar.gz"
      sha256 "c3052438dc57edf864d864cf1d7c4913830d3c08089923c4fc96527995d0bee7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.13.0/occ-0.13.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cc24ef76c7ba0da5a28ff473b4ee992cec9674fed149c4471124c550c38bb267"
    end
    on_intel do
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.13.0/occ-0.13.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8509f78ab23fb7d3467cfda63aa57ed7e9480e525a1a576e2b8a80ff3e14bb7d"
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

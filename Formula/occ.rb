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
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.14.2/occ-0.14.2-aarch64-apple-darwin.tar.gz"
      sha256 "07808b756fe4fe473e0c32cad34d68b8323249a23cc231e13c541018de72c5c0"
    end
    on_intel do
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.14.2/occ-0.14.2-x86_64-apple-darwin.tar.gz"
      sha256 "4f512b6d66332c990cab4590576ab89071a298ea8ce87692a9c0c4d5253a6d0d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.14.2/occ-0.14.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cc31814eec871d5c7bc5dcf25bdce21c64b587c5de6a9f6ff7368bc0dc2b75f6"
    end
    on_intel do
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.14.2/occ-0.14.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "33c4ef23878eb2bd9cc551be07b413248dd16d6d3a54784677ce6552716e47e9"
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

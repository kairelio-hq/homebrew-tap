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
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.10.0/occ-0.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "ca61dce45bbd49ea354cbf1c1c92f2b0577fea00eb1ec852a948170f7ab6d4eb"
    end
    on_intel do
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.10.0/occ-0.10.0-x86_64-apple-darwin.tar.gz"
      sha256 "8ac386d9fbb847b9d6f350ef56ae75e4c842bb0f2fcf3a8e712224b547df2ab7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.10.0/occ-0.10.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8a05b5230baabad63598fcf70516525b184a14809b50d80d7aac98214427a13b"
    end
    on_intel do
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.10.0/occ-0.10.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e8e4ce3f8827b89eb0167f522ea97e95123a3f2bbd6ab9f2cf778ff193919534"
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

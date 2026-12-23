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
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.14.4/occ-0.14.4-aarch64-apple-darwin.tar.gz"
      sha256 "b930e4552dc84738da09f24eac235cf18ec62af55b6871dfd80de53056546d84"
    end
    on_intel do
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.14.4/occ-0.14.4-x86_64-apple-darwin.tar.gz"
      sha256 "8e271c55596b909c411d250d5f510afaaa12671d2372b76325bc693f5fd36630"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.14.4/occ-0.14.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f8ab5dd0edc11edfd12baf5d5670cd1a9b3aa16155e871cc02bc6c02c4fe3f22"
    end
    on_intel do
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.14.4/occ-0.14.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "88dccdf7ba66226fa7e9a9d0031b647fd452bb12bea5912b2509d5086704c8f6"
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

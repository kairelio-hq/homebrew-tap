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
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.11.0/occ-0.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "e9b62a9c640cc1eb13c36e06da233ee4ab942f9eac57806085dd31409f2db0ef"
    end
    on_intel do
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.11.0/occ-0.11.0-x86_64-apple-darwin.tar.gz"
      sha256 "37dec825dbe033922b6d055f5af5ec39da4c276587769277dc0fa075102802c6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.11.0/occ-0.11.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "06a1a248dbfb2b407d039c48d10cab3392572872fa0bc2af28074dbb51ed9254"
    end
    on_intel do
      url "https://github.com/kairelio-hq/occ-releases/releases/download/v0.11.0/occ-0.11.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5f526a030f5a6b1b1df7300d4646e9f7b436a365e7ced79d068bd58048421657"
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

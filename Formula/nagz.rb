class Nagz < Formula
  desc "Standalone Rust linter for clippy's checks that need no compiling"
  homepage "https://github.com/tinkworks/nagz"
  url "https://github.com/tinkworks/nagz/releases/download/v0.1.0/nagz-aarch64-apple-darwin-v0.1.0.tar.gz"
  sha256 "e74b77fe365b7050b2198f12481b5b202250891ddcc0dffd4a8c0616be20580f"
  license "FSL-1.1-ALv2"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/tinkworks/nagz/releases/download/v0.1.0/nagz-aarch64-unknown-linux-musl-v0.1.0.tar.gz"
      sha256 "80a17d556d89291291310c04a43a22e9879efbfc399c8ac0936dbe186d9fa090"
    end
    on_intel do
      url "https://github.com/tinkworks/nagz/releases/download/v0.1.0/nagz-x86_64-unknown-linux-musl-v0.1.0.tar.gz"
      sha256 "3639f230845bba6a4613dbea1ecae376d2bc992128beff930b8c140f6cd6702c"
    end
  end

  def install
    bin.install "nagz"
  end

  test do
    assert_match "nagz #{version}", shell_output("#{bin}/nagz --version")
  end
end

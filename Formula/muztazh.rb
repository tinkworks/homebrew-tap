class Muztazh < Formula
  desc "Set up cargo and Gradle for a muztazh package cache and manage its tokens"
  homepage "https://github.com/tinkworks/muztazh"
  url "https://github.com/tinkworks/muztazh/releases/download/v0.1.0/muztazh-aarch64-apple-darwin-v0.1.0.tar.gz"
  sha256 "b7b4bfe98446ce8dbbfc834dcfa2d45d038b0638cdc3791cc1b2aed72891df85"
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
      url "https://github.com/tinkworks/muztazh/releases/download/v0.1.0/muztazh-aarch64-unknown-linux-musl-v0.1.0.tar.gz"
      sha256 "2fd9652422af936034808c12f0a27f0ef566df81e2d794cd7c34e0f2f701b76f"
    end
    on_intel do
      url "https://github.com/tinkworks/muztazh/releases/download/v0.1.0/muztazh-x86_64-unknown-linux-musl-v0.1.0.tar.gz"
      sha256 "6fcedb16dd6669d41ea779a4fc7f06c588538e260d1175ff348664c213b52f3d"
    end
  end

  def install
    bin.install "muztazh"
  end

  test do
    assert_match "muztazh #{version}", shell_output("#{bin}/muztazh --version")
  end
end

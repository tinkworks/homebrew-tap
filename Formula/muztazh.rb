class Muztazh < Formula
  desc "Set up cargo and Gradle for a muztazh package cache and manage its tokens"
  homepage "https://github.com/tinkworks/muztazh"
  url "https://github.com/tinkworks/muztazh/releases/download/v0.1.2/muztazh-aarch64-apple-darwin-v0.1.2.tar.gz"
  sha256 "05cdab66d8faf4f877b9818dbe93bed9ea4d7844352ca20ae06af7f96d417373"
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
      url "https://github.com/tinkworks/muztazh/releases/download/v0.1.2/muztazh-aarch64-unknown-linux-musl-v0.1.2.tar.gz"
      sha256 "6c03f26487b616fb082fe8c179c88e83cce454dad6955dad7757362745f44be5"
    end
    on_intel do
      url "https://github.com/tinkworks/muztazh/releases/download/v0.1.2/muztazh-x86_64-unknown-linux-musl-v0.1.2.tar.gz"
      sha256 "94df810819e27f308d619f54bee3275aa779f2e4bb3d781cd946dca11f789c75"
    end
  end

  def install
    bin.install "muztazh"
  end

  test do
    assert_match "muztazh #{version}", shell_output("#{bin}/muztazh --version")
  end
end

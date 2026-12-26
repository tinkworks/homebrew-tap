class Tlala < Formula
  desc "Model checker for TLA+ specifications that needs no Java"
  homepage "https://github.com/tinkworks/tlala"
  url "https://github.com/tinkworks/tlala/releases/download/v0.1.2/tlala-aarch64-apple-darwin-v0.1.2.tar.gz"
  sha256 "0b090851d215e1f0df02ceed946ecdf04044a104e34ca5c85470fbc31305cd32"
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
      url "https://github.com/tinkworks/tlala/releases/download/v0.1.2/tlala-aarch64-unknown-linux-musl-v0.1.2.tar.gz"
      sha256 "f3f1e5e7c3291b699c037f4e5ee09ea9480ff8e0bdb0a520692f0633b6e85c76"
    end
    on_intel do
      url "https://github.com/tinkworks/tlala/releases/download/v0.1.2/tlala-x86_64-unknown-linux-musl-v0.1.2.tar.gz"
      sha256 "beb17682953549527e102ed385a9b82013494675fa57313474cc4e7470c9b948"
    end
  end

  def install
    bin.install "tlala"
  end

  test do
    assert_match "tlala #{version}", shell_output("#{bin}/tlala --version")
  end
end

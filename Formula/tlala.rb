class Tlala < Formula
  desc "Model checker for TLA+ specifications that needs no Java"
  homepage "https://github.com/tinkworks/tlala"
  url "https://github.com/tinkworks/tlala/releases/download/v0.1.5/tlala-aarch64-apple-darwin-v0.1.5.tar.gz"
  sha256 "4b38045962dfdc9e22a197463cc752cc388e7ed31c710b2a83f5af95dcfcdbd1"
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
      url "https://github.com/tinkworks/tlala/releases/download/v0.1.5/tlala-aarch64-unknown-linux-musl-v0.1.5.tar.gz"
      sha256 "002c790bc41f0010f0d1a27f3a43f5dd927a48fd5615e0af0e94342d0d23cb5b"
    end
    on_intel do
      url "https://github.com/tinkworks/tlala/releases/download/v0.1.5/tlala-x86_64-unknown-linux-musl-v0.1.5.tar.gz"
      sha256 "ed23ae725118486b226bd0a27d5eb174a7e1fe081f0a444a626f6791381aa9ed"
    end
  end

  def install
    bin.install "tlala"
  end

  test do
    assert_match "tlala #{version}", shell_output("#{bin}/tlala --version")
  end
end

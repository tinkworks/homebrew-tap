class Nagz < Formula
  desc "Standalone Rust linter for clippy's checks that need no compiling"
  homepage "https://github.com/tinkworks/nagz"
  url "https://github.com/tinkworks/nagz/releases/download/v0.2.0/nagz-aarch64-apple-darwin-v0.2.0.tar.gz"
  sha256 "7719d1a32152260c636a311ca05ec0709bd4b0e4531a87f0655a76bc0171cc3e"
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
      url "https://github.com/tinkworks/nagz/releases/download/v0.2.0/nagz-aarch64-unknown-linux-musl-v0.2.0.tar.gz"
      sha256 "b6a22a447b3ecd5661472a2da696ee17becbcc64ef368c862c842e4f5ba7572f"
    end
    on_intel do
      url "https://github.com/tinkworks/nagz/releases/download/v0.2.0/nagz-x86_64-unknown-linux-musl-v0.2.0.tar.gz"
      sha256 "348a361719a3e245cbafd31ffd888348aca604d46ebe280a61b59e8fe2609c50"
    end
  end

  def install
    bin.install "nagz"
  end

  test do
    assert_match "nagz #{version}", shell_output("#{bin}/nagz --version")
  end
end

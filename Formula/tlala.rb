class Tlala < Formula
  desc "Model checker for TLA+ specifications that needs no Java"
  homepage "https://github.com/tinkworks/tlala"
  url "https://github.com/tinkworks/tlala/releases/download/v0.1.6/tlala-aarch64-apple-darwin-v0.1.6.tar.gz"
  sha256 "272bd6d7d788bf46540d16c84c2c103320b66e5ac18d9b80299aa5af3c067e69"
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
      url "https://github.com/tinkworks/tlala/releases/download/v0.1.6/tlala-aarch64-unknown-linux-musl-v0.1.6.tar.gz"
      sha256 "b3d6ae2510e30fb1db219c36bf7a78c1cf33253d812703d89b9a9e845fdbcc1f"
    end
    on_intel do
      url "https://github.com/tinkworks/tlala/releases/download/v0.1.6/tlala-x86_64-unknown-linux-musl-v0.1.6.tar.gz"
      sha256 "4faf517e7c812643be23e3a01503b9a5c7358dd50706be64bc38509f9b583127"
    end
  end

  def install
    bin.install "tlala"
  end

  test do
    assert_match "tlala #{version}", shell_output("#{bin}/tlala --version")
  end
end

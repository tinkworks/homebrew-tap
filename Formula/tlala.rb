class Tlala < Formula
  desc "Model checker for TLA+ specifications that needs no Java"
  homepage "https://github.com/tinkworks/tlala"
  url "https://github.com/tinkworks/tlala/releases/download/v0.1.3/tlala-aarch64-apple-darwin-v0.1.3.tar.gz"
  sha256 "515faf574f7164582a20e42abd03558c5aa0deb2b2057295fe515459f1887d75"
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
      url "https://github.com/tinkworks/tlala/releases/download/v0.1.3/tlala-aarch64-unknown-linux-musl-v0.1.3.tar.gz"
      sha256 "134a87476d36e56ca5cbd2513e1402daae919dbd717ecd43f59d25e9a372bc5b"
    end
    on_intel do
      url "https://github.com/tinkworks/tlala/releases/download/v0.1.3/tlala-x86_64-unknown-linux-musl-v0.1.3.tar.gz"
      sha256 "6b70df77b81fb64d7a88434736dc4b7184fbd8de93bfcbb6d9283934311feea1"
    end
  end

  def install
    bin.install "tlala"
  end

  test do
    assert_match "tlala #{version}", shell_output("#{bin}/tlala --version")
  end
end

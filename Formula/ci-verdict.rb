class CiVerdict < Formula
  desc "Decide which CI checks a change needs and whether they all passed"
  homepage "https://github.com/tinkworks/ci-verdict"
  url "https://github.com/tinkworks/ci-verdict/releases/download/v0.4.3/ci-verdict-aarch64-apple-darwin-v0.4.3.tar.gz"
  sha256 "b55d22de124a5a5fb0118a02c7e9255d0f6f155c2d20f15e88f31e1224e4a63f"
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
      url "https://github.com/tinkworks/ci-verdict/releases/download/v0.4.3/ci-verdict-aarch64-unknown-linux-musl-v0.4.3.tar.gz"
      sha256 "0dea2f773093b30637de8ac41899227105ac4039e532fef868df13e7dbc65799"
    end
    on_intel do
      url "https://github.com/tinkworks/ci-verdict/releases/download/v0.4.3/ci-verdict-x86_64-unknown-linux-musl-v0.4.3.tar.gz"
      sha256 "015bd6df4d63a185173693a54735a956e0881c05ee582c73b54a185570d916ff"
    end
  end

  def install
    bin.install "ci-verdict"
  end

  test do
    assert_match "ci-verdict #{version}", shell_output("#{bin}/ci-verdict --version")
  end
end

class ReleasePlan < Formula
  desc "Decide what a push, tag or pull request would release"
  homepage "https://github.com/tinkworks/release-plan"
  url "https://github.com/tinkworks/release-plan/releases/download/v0.5.1/release-plan-aarch64-apple-darwin-v0.5.1.tar.gz"
  sha256 "a01391455f3db153efbeb2f6e3e94ec13a9c74235c396d68d9098a9e34272c2f"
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
      url "https://github.com/tinkworks/release-plan/releases/download/v0.5.1/release-plan-aarch64-unknown-linux-musl-v0.5.1.tar.gz"
      sha256 "312cf5e97e0eec94f2dc33d683cc215e91c28f3dff06d36dab72913d673dcc7b"
    end
    on_intel do
      url "https://github.com/tinkworks/release-plan/releases/download/v0.5.1/release-plan-x86_64-unknown-linux-musl-v0.5.1.tar.gz"
      sha256 "2f17ff39b38e5bd6d6623a108f16b365ecd78d84c4fc64ba0075b5813e6f4682"
    end
  end

  def install
    bin.install "release-plan"
  end

  test do
    assert_match "release-plan #{version}", shell_output("#{bin}/release-plan --version")
  end
end

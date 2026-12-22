class OneUnit < Formula
  desc "Run one test or lint one crate and say whether it passed"
  homepage "https://github.com/tinkworks/one-unit"
  url "https://github.com/tinkworks/one-unit/releases/download/v0.3.7/one-unit-aarch64-apple-darwin-v0.3.7.tar.gz"
  sha256 "1a984915c2aff4ad0cdf2d3ebd53ebc728426ee4dead7032ac36c6db6b162790"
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
      url "https://github.com/tinkworks/one-unit/releases/download/v0.3.7/one-unit-aarch64-unknown-linux-musl-v0.3.7.tar.gz"
      sha256 "da71625698de855cb7a533b41a1d91c3c1b4398997d9920efa66e40711700242"
    end
    on_intel do
      url "https://github.com/tinkworks/one-unit/releases/download/v0.3.7/one-unit-x86_64-unknown-linux-musl-v0.3.7.tar.gz"
      sha256 "a610712f61c369d48e6d82ad5d4ababb944ceceb5558ae6ca21ea227bb9a58c1"
    end
  end

  def install
    bin.install "one-unit"
  end

  test do
    assert_match "one-unit #{version}", shell_output("#{bin}/one-unit --version")
  end
end

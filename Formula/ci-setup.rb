class CiSetup < Formula
  desc "Fetch code, Rust toolchain and dependency cache for a CI job at once"
  homepage "https://github.com/tinkworks/ci-setup"
  url "https://github.com/tinkworks/ci-setup/releases/download/v0.3.11/ci-setup-aarch64-apple-darwin-v0.3.11.tar.gz"
  sha256 "c868e67a900f67533b7b07c3ee3386d93e55da82c1596675b9b98e0a6805ade6"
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
      url "https://github.com/tinkworks/ci-setup/releases/download/v0.3.11/ci-setup-aarch64-unknown-linux-musl-v0.3.11.tar.gz"
      sha256 "5674f61c22ba115a12457825981667b3213e8debd4e7b92c6d0d0097436c7dbe"
    end
    on_intel do
      url "https://github.com/tinkworks/ci-setup/releases/download/v0.3.11/ci-setup-x86_64-unknown-linux-musl-v0.3.11.tar.gz"
      sha256 "305d8432f639a551f5b226a769f21ff65ab23d7f400721bba944530a6871c94f"
    end
  end

  def install
    bin.install "ci-setup"
  end

  test do
    assert_match "ci-setup #{version}", shell_output("#{bin}/ci-setup --version")
  end
end

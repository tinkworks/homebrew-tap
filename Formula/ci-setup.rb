class CiSetup < Formula
  desc "Fetch code, Rust toolchain and dependency cache for a CI job at once"
  homepage "https://github.com/tinkworks/ci-setup"
  url "https://github.com/tinkworks/ci-setup/releases/download/v0.5.0/ci-setup-aarch64-apple-darwin-v0.5.0.tar.gz"
  sha256 "4e219237430f78dce77b6125ce32d82330ac50b1193e19b58636b5f608951e3c"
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
      url "https://github.com/tinkworks/ci-setup/releases/download/v0.5.0/ci-setup-aarch64-unknown-linux-musl-v0.5.0.tar.gz"
      sha256 "181802f870cff77aab3b186143c73c7d581ee063b5072ce18c53ff41fa505fcd"
    end
    on_intel do
      url "https://github.com/tinkworks/ci-setup/releases/download/v0.5.0/ci-setup-x86_64-unknown-linux-musl-v0.5.0.tar.gz"
      sha256 "3ded11d6e9b1a211862a0fdcfb0d27a44c9115b8b10408236cdea15aa6647c72"
    end
  end

  def install
    bin.install "ci-setup"
  end

  test do
    assert_match "ci-setup #{version}", shell_output("#{bin}/ci-setup --version")
  end
end

class LockRules < Formula
  desc "Show what a change did to Cargo.lock and fail on what needs a person"
  homepage "https://github.com/tinkworks/lock-rules"
  url "https://github.com/tinkworks/lock-rules/releases/download/v0.5.3/lock-rules-aarch64-apple-darwin-v0.5.3.tar.gz"
  sha256 "aeb6b05048c46ec5b29291c4b5a4ae4b4282ae4b557d57307cb4845e7a38aa57"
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
      url "https://github.com/tinkworks/lock-rules/releases/download/v0.5.3/lock-rules-aarch64-unknown-linux-musl-v0.5.3.tar.gz"
      sha256 "6056a303648dddea2b3f2898a0f77279baa35f9b5f4e4ec10a1d19958191ec7d"
    end
    on_intel do
      url "https://github.com/tinkworks/lock-rules/releases/download/v0.5.3/lock-rules-x86_64-unknown-linux-musl-v0.5.3.tar.gz"
      sha256 "650eed694b3b74cc443823b5d302f4e4fbdf056b9d88159958e49dedc4ae861c"
    end
  end

  def install
    bin.install "lock-rules"
  end

  test do
    assert_match "lock-rules #{version}", shell_output("#{bin}/lock-rules --version")
  end
end

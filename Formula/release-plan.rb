class ReleasePlan < Formula
  desc "Decide what a push, tag or pull request would release"
  homepage "https://github.com/tinkworks/release-plan"
  url "https://github.com/tinkworks/release-plan/releases/download/v0.4.8/release-plan-aarch64-apple-darwin-v0.4.8.tar.gz"
  sha256 "5a51c96837982559cd2c689a95172a10557b54eb6af6548bec4edac20ba51cee"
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
      url "https://github.com/tinkworks/release-plan/releases/download/v0.4.8/release-plan-aarch64-unknown-linux-musl-v0.4.8.tar.gz"
      sha256 "21e6c8c8d59bd5d55d8b7bb89a5a7b52d35cc6c7fdb0292865609e8f88b537f0"
    end
    on_intel do
      url "https://github.com/tinkworks/release-plan/releases/download/v0.4.8/release-plan-x86_64-unknown-linux-musl-v0.4.8.tar.gz"
      sha256 "7b605a631055090f869d75ceab4b57b1f4b0597f28e2225894ebc25f23abdd73"
    end
  end

  def install
    bin.install "release-plan"
  end

  test do
    assert_match "release-plan #{version}", shell_output("#{bin}/release-plan --version")
  end
end

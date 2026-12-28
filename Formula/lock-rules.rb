class LockRules < Formula
  desc "Show what a change did to Cargo.lock and fail on what needs a person"
  homepage "https://github.com/tinkworks/lock-rules"
  url "https://github.com/tinkworks/lock-rules/releases/download/v0.5.5/lock-rules-aarch64-apple-darwin-v0.5.5.tar.gz"
  sha256 "cc3dfa7219f9f84f3dd8ca9bf72818529b8760b96aad6c8109371f40dc1107e5"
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
      url "https://github.com/tinkworks/lock-rules/releases/download/v0.5.5/lock-rules-aarch64-unknown-linux-musl-v0.5.5.tar.gz"
      sha256 "55ee9221579f1ce4b1f26122ebd0aa2dfb533f970e9f1d1057034dce199fc527"
    end
    on_intel do
      url "https://github.com/tinkworks/lock-rules/releases/download/v0.5.5/lock-rules-x86_64-unknown-linux-musl-v0.5.5.tar.gz"
      sha256 "38ffc17c6ca455c54d9766a28cf8864d66647d5a8f8ac1ed0b768d55320389fd"
    end
  end

  def install
    bin.install "lock-rules"
  end

  test do
    assert_match "lock-rules #{version}", shell_output("#{bin}/lock-rules --version")
  end
end

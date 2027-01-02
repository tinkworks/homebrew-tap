class RepoRules < Formula
  desc "Check a repository's written rules without compiling anything"
  homepage "https://github.com/tinkworks/repo-rules"
  url "https://github.com/tinkworks/repo-rules/releases/download/v0.6.0/repo-rules-aarch64-apple-darwin-v0.6.0.tar.gz"
  sha256 "baa88871e7c033bc0a04ac1879bcd26c11cfb2f622c68c9714deef92e851dbf3"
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
      url "https://github.com/tinkworks/repo-rules/releases/download/v0.6.0/repo-rules-aarch64-unknown-linux-musl-v0.6.0.tar.gz"
      sha256 "fedfc586c2579d275b18e5fe1db008f89526abc9112a34e98757ef9a2ed6d9f3"
    end
    on_intel do
      url "https://github.com/tinkworks/repo-rules/releases/download/v0.6.0/repo-rules-x86_64-unknown-linux-musl-v0.6.0.tar.gz"
      sha256 "20361a430dfb0bcf2fdbb9ad41c0fbc49eee7633c63c56f577ddc11fe8741d9b"
    end
  end

  def install
    bin.install "repo-rules"
  end

  test do
    assert_match "repo-rules #{version}", shell_output("#{bin}/repo-rules --version")
  end
end

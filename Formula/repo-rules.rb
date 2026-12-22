class RepoRules < Formula
  desc "Check a repository's written rules without compiling anything"
  homepage "https://github.com/tinkworks/repo-rules"
  url "https://github.com/tinkworks/repo-rules/releases/download/v0.5.3/repo-rules-aarch64-apple-darwin-v0.5.3.tar.gz"
  sha256 "ba1dd737e81e22209108e454285296a3695eb32a5af6b98cf659e88c19852a3a"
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
      url "https://github.com/tinkworks/repo-rules/releases/download/v0.5.3/repo-rules-aarch64-unknown-linux-musl-v0.5.3.tar.gz"
      sha256 "70db4673fcc6a7fa25d291b06621fddec0375ba0f6d36ccec3864e8270e92f25"
    end
    on_intel do
      url "https://github.com/tinkworks/repo-rules/releases/download/v0.5.3/repo-rules-x86_64-unknown-linux-musl-v0.5.3.tar.gz"
      sha256 "4cfcc02942f913c8d62bbe9cfc3e278382bed7c05fd35242aa69779ff475ea2c"
    end
  end

  def install
    bin.install "repo-rules"
  end

  test do
    assert_match "repo-rules #{version}", shell_output("#{bin}/repo-rules --version")
  end
end

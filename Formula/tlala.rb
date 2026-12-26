class Tlala < Formula
  desc "Model checker for TLA+ specifications that needs no Java"
  homepage "https://github.com/tinkworks/tlala"
  url "https://github.com/tinkworks/tlala/releases/download/v0.1.1/tlala-aarch64-apple-darwin-v0.1.1.tar.gz"
  sha256 "5608f0f5b863933c38c405bcc9d0a150c221941cb346a505b347b82a42226b8a"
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
      url "https://github.com/tinkworks/tlala/releases/download/v0.1.1/tlala-aarch64-unknown-linux-musl-v0.1.1.tar.gz"
      sha256 "ab4587552cb943a9f4777c7e827c26f6d3918d0ccec7737d3589eb8da86ec814"
    end
    on_intel do
      url "https://github.com/tinkworks/tlala/releases/download/v0.1.1/tlala-x86_64-unknown-linux-musl-v0.1.1.tar.gz"
      sha256 "1c558398d67d6f5449d243791eaa1e54f825f91fd7cc4193dcfff633f932e9cf"
    end
  end

  def install
    bin.install "tlala"
  end

  test do
    assert_match "tlala #{version}", shell_output("#{bin}/tlala --version")
  end
end

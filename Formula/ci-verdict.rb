class CiVerdict < Formula
  desc "Decide which CI checks a change needs and whether they all passed"
  homepage "https://github.com/tinkworks/ci-verdict"
  url "https://github.com/tinkworks/ci-verdict/releases/download/v0.5.1/ci-verdict-aarch64-apple-darwin-v0.5.1.tar.gz"
  sha256 "2ee2bd914215b663833d3f67601c829f80e381c1f00091ca4eed0e7fab8eb779"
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
      url "https://github.com/tinkworks/ci-verdict/releases/download/v0.5.1/ci-verdict-aarch64-unknown-linux-musl-v0.5.1.tar.gz"
      sha256 "78571884a791ff6eb4d9e9e59864c425417f91e6da83fc26f445a5497174ac26"
    end
    on_intel do
      url "https://github.com/tinkworks/ci-verdict/releases/download/v0.5.1/ci-verdict-x86_64-unknown-linux-musl-v0.5.1.tar.gz"
      sha256 "6cfd1e907bc62a1906ad13a6071713e6cbbd0564a484d2cc3f8a1719dfdf9dad"
    end
  end

  def install
    bin.install "ci-verdict"
  end

  test do
    assert_match "ci-verdict #{version}", shell_output("#{bin}/ci-verdict --version")
  end
end

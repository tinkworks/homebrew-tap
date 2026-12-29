class Tlala < Formula
  desc "Model checker for TLA+ specifications that needs no Java"
  homepage "https://github.com/tinkworks/tlala"
  url "https://github.com/tinkworks/tlala/releases/download/v0.1.7/tlala-aarch64-apple-darwin-v0.1.7.tar.gz"
  sha256 "c5d2e2b509133bc2e1c9d8cba92dde25836727260bb2d67351c93ac744e06497"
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
      url "https://github.com/tinkworks/tlala/releases/download/v0.1.7/tlala-aarch64-unknown-linux-musl-v0.1.7.tar.gz"
      sha256 "caaadebbe0bfe94e720dcfca873862673394b1b32e97afcb7d489aff2b35e179"
    end
    on_intel do
      url "https://github.com/tinkworks/tlala/releases/download/v0.1.7/tlala-x86_64-unknown-linux-musl-v0.1.7.tar.gz"
      sha256 "d2947fc8391197030e66657dc12096b543a857760f8909dee770aac89974d981"
    end
  end

  def install
    bin.install "tlala"
  end

  test do
    assert_match "tlala #{version}", shell_output("#{bin}/tlala --version")
  end
end

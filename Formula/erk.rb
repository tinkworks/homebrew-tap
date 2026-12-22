class Erk < Formula
  desc "Find and remove secrets from text before it leaves your machine"
  homepage "https://github.com/tinkworks/erk"
  license "FSL-1.1-ALv2"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/tinkworks/erk/releases/download/v0.1.0/erk-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "5d467386e67ba6797308a1d116a80d9c00f41d4e8165bc0b56c750751e31da26"
    end
    on_intel do
      url "https://github.com/tinkworks/erk/releases/download/v0.1.0/erk-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "5623f55090da002f73370befef5d8115b3ecd254a37953911c71d5df79332ed6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinkworks/erk/releases/download/v0.1.0/erk-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cbad0d33c8f095e42e767971f9da537530f3b147a5eb2673c5f4c5df5a0c226e"
    end
    on_intel do
      url "https://github.com/tinkworks/erk/releases/download/v0.1.0/erk-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e0376b485c8a863f2d4da6f958ea4f735f95bc94bb5d387a8ee75ffbbd07f236"
    end
  end

  def install
    bin.install "erk"
    doc.install "README.md"
  end

  test do
    assert_match "erk #{version}", shell_output("#{bin}/erk --version")
  end
end

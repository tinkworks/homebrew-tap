class RustBuild < Formula
  desc "HTTP/1.1+2 server, client, and load generator (reseetz)"
  homepage "https://github.com/tinkworks/reseetz"
  version "0.1.0"
  license "FSL-1.1-ALv2"

  on_macos do
    on_arm do
      url "https://github.com/tinkworks/reseetz/releases/download/v0.1.0/reseetz-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "747026cac4451dd8b5197ea51144a5731598fedb6c23c52eb1a971968a6ba26f"
    end
    on_intel do
      url "https://github.com/tinkworks/reseetz/releases/download/v0.1.0/reseetz-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "636804007b7a05ae4fbfea33c32b7606b08f17b23dbe7354a06b786077e17b18"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinkworks/reseetz/releases/download/v0.1.0/reseetz-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0dfa7c889cdd27ac2bf0b50c5dd1bf3593ffe709542bde5cbeaf04b095cbcc8d"
    end
    on_intel do
      url "https://github.com/tinkworks/reseetz/releases/download/v0.1.0/reseetz-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9a94cf224321209bd459229847384cc410a6587a8c48c6bd980ddf57503ffe01"
    end
  end

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    bin.install "reseetz"
    doc.install "README.md"
  end

  test do
    assert_match "reseetz #{version}", shell_output("#{bin}/reseetz --version")
  end
end

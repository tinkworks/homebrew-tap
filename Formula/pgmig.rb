class Pgmig < Formula
  desc "Postgres schema migrations from plain SQL"
  homepage "https://github.com/tinkworks/pgmig"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/tinkworks/pgmig/releases/download/v0.2.1/pgmig-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "3dd5478d0dfc3b8936c13b850efc7aaafa2b5c9e2f75029863276d22123de887"
    end
    on_intel do
      url "https://github.com/tinkworks/pgmig/releases/download/v0.2.1/pgmig-v0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "247e258ae89f3fb83bdfae0bffa89c1d79cb0d836e2cc1a8fb93695339beaecd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinkworks/pgmig/releases/download/v0.2.1/pgmig-v0.2.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9b57abc1959339b42064ff188ca394c2c0217ddc1346ee6662db66ce2873c8e4"
    end
    on_intel do
      url "https://github.com/tinkworks/pgmig/releases/download/v0.2.1/pgmig-v0.2.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8ca6691d32f2efa2300dd0b3d3451c7ec541ed4109fe4ccccdb753262c58bec0"
    end
  end

  def install
    bin.install "pgmig"
    doc.install "README.md"
  end

  test do
    assert_match "pgmig #{version}", shell_output("#{bin}/pgmig --version")
  end
end

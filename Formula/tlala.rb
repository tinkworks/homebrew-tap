class Tlala < Formula
  desc "Model checker for TLA+ specifications that needs no Java"
  homepage "https://github.com/tinkworks/tlala"
  url "https://github.com/tinkworks/tlala/releases/download/v0.1.4/tlala-aarch64-apple-darwin-v0.1.4.tar.gz"
  sha256 "95dae5c7d486a868ad3dee931f080dc1400d619d6d60a82fedd7053eebc38073"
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
      url "https://github.com/tinkworks/tlala/releases/download/v0.1.4/tlala-aarch64-unknown-linux-musl-v0.1.4.tar.gz"
      sha256 "13ad942a5008187412b1e0d8b5daecc94c595358f1b4959ec8a2ab03ace6798f"
    end
    on_intel do
      url "https://github.com/tinkworks/tlala/releases/download/v0.1.4/tlala-x86_64-unknown-linux-musl-v0.1.4.tar.gz"
      sha256 "6e519211880a3243245968205e67cee6ad3e2282cf5f15c175898f7988e2f484"
    end
  end

  def install
    bin.install "tlala"
  end

  test do
    assert_match "tlala #{version}", shell_output("#{bin}/tlala --version")
  end
end

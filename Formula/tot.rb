class Tot < Formula
  desc "Small, fast decision models that classify, score and detect"
  homepage "https://github.com/tinkworks/tot"
  license "FSL-1.1-ALv2"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/tinkworks/tot/releases/download/v0.1.0/tot-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "b6fb86d4a6458f9c238bbc24731cf7b578a31e72a0ba0a29d60b4245b1c1f624"
    end
    on_intel do
      url "https://github.com/tinkworks/tot/releases/download/v0.1.0/tot-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "06235f39fc6e666c3b0830e0bdfd7178ac70f5c514fa224534742a89ab6b58f6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinkworks/tot/releases/download/v0.1.0/tot-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "542247adf4b03d40504d3417bffda3fe55e5b180199f2f18320099666d349601"
    end
    on_intel do
      url "https://github.com/tinkworks/tot/releases/download/v0.1.0/tot-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "951e60ec81838b8965d8ee027feffa9415ec0dff4ccf3ed04c9153ffe3958b3f"
    end
  end

  def install
    bin.install "tot"
    doc.install "README.md"
  end

  test do
    assert_match "tot #{version}", shell_output("#{bin}/tot --version")
  end
end

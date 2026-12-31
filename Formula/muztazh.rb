class Muztazh < Formula
  desc "Set up cargo and Gradle for a muztazh package cache and manage its tokens"
  homepage "https://github.com/tinkworks/muztazh"
  url "https://github.com/tinkworks/muztazh/releases/download/v0.1.1/muztazh-aarch64-apple-darwin-v0.1.1.tar.gz"
  sha256 "21db6a0de9c88b3e4dfcee90b37bff56e9407b78cebed463cfdb0a328244f0af"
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
      url "https://github.com/tinkworks/muztazh/releases/download/v0.1.1/muztazh-aarch64-unknown-linux-musl-v0.1.1.tar.gz"
      sha256 "c339cf140a3cf12feaeb18b1b5fe7b51c40dfcf1129f4c06a55d88524f9c4987"
    end
    on_intel do
      url "https://github.com/tinkworks/muztazh/releases/download/v0.1.1/muztazh-x86_64-unknown-linux-musl-v0.1.1.tar.gz"
      sha256 "01a01b6550db93b54f296bfd918124a0bd7c8772f08aef92cd2e9ca1d3d07411"
    end
  end

  def install
    bin.install "muztazh"
  end

  test do
    assert_match "muztazh #{version}", shell_output("#{bin}/muztazh --version")
  end
end

class Pgmem < Formula
  desc "In-memory Postgres-wire-compatible database for tests"
  homepage "https://github.com/tinkworks/pgmem"
  license "FSL-1.1-ALv2"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/tinkworks/pgmem/releases/download/v0.2.4/pgmem-v0.2.4-aarch64-apple-darwin.tar.gz"
      sha256 "4b814dcd6cc1197b7ed5b008c7fc113ef8b859f66663906b24471c58ae2426e1"
    end
    on_intel do
      url "https://github.com/tinkworks/pgmem/releases/download/v0.2.4/pgmem-v0.2.4-x86_64-apple-darwin.tar.gz"
      sha256 "feed1b3c8803bca9906c6150726fa34741aa79ca412e84a8fa0a101582f483ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinkworks/pgmem/releases/download/v0.2.4/pgmem-v0.2.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "04da8486f70aaa181d92554fabca08266bfdc14ee1453dedd463e1f4b2330879"
    end
    on_intel do
      url "https://github.com/tinkworks/pgmem/releases/download/v0.2.4/pgmem-v0.2.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1b5416aeafe7fc8900e0cdc636f034ab03d76bd9ed58afc7d6d2e684c24f0fb5"
    end
  end

  def install
    bin.install "pgmem"
    doc.install "README.md"
  end

  test do
    assert_match "pgmem #{version}", shell_output("#{bin}/pgmem --version")
  end
end

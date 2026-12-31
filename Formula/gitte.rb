class Gitte < Formula
  desc "Simple Git client for the terminal"
  homepage "https://github.com/gowizzard/gitte"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gowizzard/gitte/releases/download/v0.6.0/gitte-0.6.0-aarch64-macos.tar.gz"
      sha256 "648bfea9bd2e53dabdb2dadb8856cd1e95fed65b8ecd0db36de17d36c91c02ec"
    end
    on_intel do
      url "https://github.com/gowizzard/gitte/releases/download/v0.6.0/gitte-0.6.0-x86_64-macos.tar.gz"
      sha256 "be469825817aaf6bce1b0c9981f4811d5e89c6e54b2f571bdd0d67bbbc0ff3ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gowizzard/gitte/releases/download/v0.6.0/gitte-0.6.0-aarch64-linux.tar.gz"
      sha256 "9d2c5adbec119b9f3ea124b235d5bab652f7dcf5512e747f37ca4e30525cf5e6"
    end
    on_intel do
      url "https://github.com/gowizzard/gitte/releases/download/v0.6.0/gitte-0.6.0-x86_64-linux.tar.gz"
      sha256 "86ce41f416ad7004d07fb54be1b34f6f415aada02d7415159a6f70d983955743"
    end
  end

  def install
    bin.install "gitte"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gitte --version")
  end
end

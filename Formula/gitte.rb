class Gitte < Formula
  desc "Simple Git client for the terminal"
  homepage "https://github.com/gowizzard/gitte"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gowizzard/gitte/releases/download/v0.3.0/gitte-0.3.0-aarch64-macos.tar.gz"
      sha256 "c125410e142ab056fa2589c0a6614f90066a7980eb6287c67458721b3554c4c8"
    end
    on_intel do
      url "https://github.com/gowizzard/gitte/releases/download/v0.3.0/gitte-0.3.0-x86_64-macos.tar.gz"
      sha256 "b08a9f0eb5db211180bb8fb3bd1b287c8f76c3302e491aafcc1e01100312930a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gowizzard/gitte/releases/download/v0.3.0/gitte-0.3.0-aarch64-linux.tar.gz"
      sha256 "e24428b7886aba62a9dc2367c0babe3c1ceb954a8187a674fe0cb4fa50a598a9"
    end
    on_intel do
      url "https://github.com/gowizzard/gitte/releases/download/v0.3.0/gitte-0.3.0-x86_64-linux.tar.gz"
      sha256 "85ab15df64eb515f16cba0a78ff374be3a69fbacbed747c9f89916dd23842ab6"
    end
  end

  def install
    bin.install "gitte"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gitte --version")
  end
end

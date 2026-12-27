class Gitte < Formula
  desc "Simple Git client for the terminal"
  homepage "https://github.com/gowizzard/gitte"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gowizzard/gitte/releases/download/v0.2.0/gitte-0.2.0-aarch64-macos.tar.gz"
      sha256 "9b9a78a47a3d3ce127289297eab48a4170f11a087e80d7fb135058d603575cd1"
    end
    on_intel do
      url "https://github.com/gowizzard/gitte/releases/download/v0.2.0/gitte-0.2.0-x86_64-macos.tar.gz"
      sha256 "860d4f944e029092db009ffbf5125faa4c89ffb5735e3467b8adb8e3662a0c2c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gowizzard/gitte/releases/download/v0.2.0/gitte-0.2.0-aarch64-linux.tar.gz"
      sha256 "e8c08736963987bbcb81ce08de6e776396107e92c9bea106698af00080cfe23b"
    end
    on_intel do
      url "https://github.com/gowizzard/gitte/releases/download/v0.2.0/gitte-0.2.0-x86_64-linux.tar.gz"
      sha256 "dbc9f8c55b30d44353cc59bafda0b75308112807ecefc3f8fca16ae1aa70ed07"
    end
  end

  def install
    bin.install "gitte"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gitte --version")
  end
end

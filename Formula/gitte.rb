class Gitte < Formula
  desc "Simple Git client for the terminal"
  homepage "https://github.com/gowizzard/gitte"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gowizzard/gitte/releases/download/v0.5.2/gitte-0.5.2-aarch64-macos.tar.gz"
      sha256 "5c1140aff2a9f185b17cb87c892d353bfb8588548c168e927415cf80da7083a5"
    end
    on_intel do
      url "https://github.com/gowizzard/gitte/releases/download/v0.5.2/gitte-0.5.2-x86_64-macos.tar.gz"
      sha256 "3e1dc5789c6004399eda2276bc790c642d92e4f9a995a5e6b3406fdbefc06af7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gowizzard/gitte/releases/download/v0.5.2/gitte-0.5.2-aarch64-linux.tar.gz"
      sha256 "d454fa48bdc0ef470c3c0fd5c3383bd094a461900b2e88d6fc430831843abed5"
    end
    on_intel do
      url "https://github.com/gowizzard/gitte/releases/download/v0.5.2/gitte-0.5.2-x86_64-linux.tar.gz"
      sha256 "3171120074e65f3c06545d59cc7b36ba6752bc07e554faf98575a5a1ce43e5bb"
    end
  end

  def install
    bin.install "gitte"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gitte --version")
  end
end

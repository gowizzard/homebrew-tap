class Gitte < Formula
  desc "Simple Git client for the terminal"
  homepage "https://github.com/gowizzard/gitte"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gowizzard/gitte/releases/download/v0.5.0/gitte-0.5.0-aarch64-macos.tar.gz"
      sha256 "fe64ed2727c67ddfe8db20e6702f91e074569e7766e79aced2431ec5255e2717"
    end
    on_intel do
      url "https://github.com/gowizzard/gitte/releases/download/v0.5.0/gitte-0.5.0-x86_64-macos.tar.gz"
      sha256 "6eecf6afd92a34847bf02c5c5f08dcf3c84779246bd7f6778a6d156d8a33e85f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gowizzard/gitte/releases/download/v0.5.0/gitte-0.5.0-aarch64-linux.tar.gz"
      sha256 "8bdf2ac0b1515f6898e43e7eb2b9ff70c10b753dfd33b85499408ef9139bdce2"
    end
    on_intel do
      url "https://github.com/gowizzard/gitte/releases/download/v0.5.0/gitte-0.5.0-x86_64-linux.tar.gz"
      sha256 "a196fbe6f1c6e445ec1d7ad698d6c357d2f3b564c89ea0562c5c832ce00fc826"
    end
  end

  def install
    bin.install "gitte"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gitte --version")
  end
end

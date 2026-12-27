class Gitte < Formula
  desc "Simple Git client for the terminal"
  homepage "https://github.com/gowizzard/gitte"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gowizzard/gitte/releases/download/v0.3.3/gitte-0.3.3-aarch64-macos.tar.gz"
      sha256 "93c2628934c519c4561ee305076a193910c7af93624538f8f713fe96644851c8"
    end
    on_intel do
      url "https://github.com/gowizzard/gitte/releases/download/v0.3.3/gitte-0.3.3-x86_64-macos.tar.gz"
      sha256 "7f89e2f6be38bc826657caded7aca97fa71d37cc3bb69c896522d1c9e764f751"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gowizzard/gitte/releases/download/v0.3.3/gitte-0.3.3-aarch64-linux.tar.gz"
      sha256 "ef1ad830cef5569b7d2249c6f7c6e20fe94540249c52085e77154dd7f1056bdd"
    end
    on_intel do
      url "https://github.com/gowizzard/gitte/releases/download/v0.3.3/gitte-0.3.3-x86_64-linux.tar.gz"
      sha256 "b31d7e5f042060eaea440a50461785b1b094f365d9f5182271cc1d300a688c50"
    end
  end

  def install
    bin.install "gitte"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gitte --version")
  end
end

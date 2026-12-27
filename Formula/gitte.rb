class Gitte < Formula
  desc "Simple Git client for the terminal"
  homepage "https://github.com/gowizzard/gitte"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gowizzard/gitte/releases/download/v0.3.1/gitte-0.3.1-aarch64-macos.tar.gz"
      sha256 "64230c41cb3a2fd640c171156508bbe575d5ead7105d4af92d24eaf4bc51dcbe"
    end
    on_intel do
      url "https://github.com/gowizzard/gitte/releases/download/v0.3.1/gitte-0.3.1-x86_64-macos.tar.gz"
      sha256 "afbff4beca219f4152947fe71a45acf6cd910f2df4760757551f20a79f6a1029"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gowizzard/gitte/releases/download/v0.3.1/gitte-0.3.1-aarch64-linux.tar.gz"
      sha256 "42a72d837bfc4ff65003460cc2cea7d0b9a23ae068bb323e8e2a8e3d2a66c073"
    end
    on_intel do
      url "https://github.com/gowizzard/gitte/releases/download/v0.3.1/gitte-0.3.1-x86_64-linux.tar.gz"
      sha256 "537c68f16f31924fe225f390e638019203a6bda37e71f2bdd7c3326ff9b9bf33"
    end
  end

  def install
    bin.install "gitte"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gitte --version")
  end
end

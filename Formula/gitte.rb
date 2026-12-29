class Gitte < Formula
  desc "Simple Git client for the terminal"
  homepage "https://github.com/gowizzard/gitte"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gowizzard/gitte/releases/download/v0.5.1/gitte-0.5.1-aarch64-macos.tar.gz"
      sha256 "f0876ea42d20e35ad400907dc8e5d810d3fec8ac54076dbed1f77e86b42fa6b3"
    end
    on_intel do
      url "https://github.com/gowizzard/gitte/releases/download/v0.5.1/gitte-0.5.1-x86_64-macos.tar.gz"
      sha256 "2d27d85a962b1c1a8283aacc4676c9ad33d232e21a6ff04770b9dd43c0cb8226"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gowizzard/gitte/releases/download/v0.5.1/gitte-0.5.1-aarch64-linux.tar.gz"
      sha256 "e368b93d937013946378ad8c75996c66cea98cac72e415e6ec52c4cc3953bf7a"
    end
    on_intel do
      url "https://github.com/gowizzard/gitte/releases/download/v0.5.1/gitte-0.5.1-x86_64-linux.tar.gz"
      sha256 "0d15bb88edc3c08503cc307013b3698203ed6474b16844a70a551aa37797d5e4"
    end
  end

  def install
    bin.install "gitte"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gitte --version")
  end
end

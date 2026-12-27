class Gitte < Formula
  desc "Simple Git client for the terminal"
  homepage "https://github.com/gowizzard/gitte"
  version "0.3.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gowizzard/gitte/releases/download/v0.3.2/gitte-0.3.2-aarch64-macos.tar.gz"
      sha256 "dd0342ab3b7bd726380f8614f2429d93473137a6f60a9ec0858e42ee0f54f2a0"
    end
    on_intel do
      url "https://github.com/gowizzard/gitte/releases/download/v0.3.2/gitte-0.3.2-x86_64-macos.tar.gz"
      sha256 "facd8a1e6796a18cf135d232f5e96e3f01649d0126ced02552a2244a924466c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gowizzard/gitte/releases/download/v0.3.2/gitte-0.3.2-aarch64-linux.tar.gz"
      sha256 "580636375be67f8a170053b22b9375947aca2b77a5980c1a1a486ccad604ff79"
    end
    on_intel do
      url "https://github.com/gowizzard/gitte/releases/download/v0.3.2/gitte-0.3.2-x86_64-linux.tar.gz"
      sha256 "43d0812f20be071b2853419f390ae9ab9f15cc42d890a554f264e10cd2692e31"
    end
  end

  def install
    bin.install "gitte"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gitte --version")
  end
end

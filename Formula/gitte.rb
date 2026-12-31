class Gitte < Formula
  desc "Simple Git client for the terminal"
  homepage "https://github.com/gowizzard/gitte"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gowizzard/gitte/releases/download/v0.6.1/gitte-0.6.1-aarch64-macos.tar.gz"
      sha256 "99c0c1e67f0a7f18b57f469e88061b929c93a1c4a1ba47986a470a1d7b1a17bc"
    end
    on_intel do
      url "https://github.com/gowizzard/gitte/releases/download/v0.6.1/gitte-0.6.1-x86_64-macos.tar.gz"
      sha256 "584b3930804ab89ac68f286a9bc7b69755dcad142c7d3a33925a6595eb6b1b2a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gowizzard/gitte/releases/download/v0.6.1/gitte-0.6.1-aarch64-linux.tar.gz"
      sha256 "e23fb6a140e01bb28434b522576d3df40a5270c7c5c9387039fe739dd9973b8b"
    end
    on_intel do
      url "https://github.com/gowizzard/gitte/releases/download/v0.6.1/gitte-0.6.1-x86_64-linux.tar.gz"
      sha256 "2bbec64160ae7d5a2ae7de21d2a80947815c372239d59ff4b372fd6c9fcca4f9"
    end
  end

  def install
    bin.install "gitte"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gitte --version")
  end
end

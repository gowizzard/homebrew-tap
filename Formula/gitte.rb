class Gitte < Formula
  desc "Simple Git client for the terminal"
  homepage "https://github.com/gowizzard/gitte"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gowizzard/gitte/releases/download/v0.4.0/gitte-0.4.0-aarch64-macos.tar.gz"
      sha256 "d9811b6e8f719638298b41f3462f1b82cb999fe3871809a86b75f284754d730a"
    end
    on_intel do
      url "https://github.com/gowizzard/gitte/releases/download/v0.4.0/gitte-0.4.0-x86_64-macos.tar.gz"
      sha256 "fa33caa51cff8cb3985db09c970ec4e90f64bcd1360c375586cf729df570a169"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gowizzard/gitte/releases/download/v0.4.0/gitte-0.4.0-aarch64-linux.tar.gz"
      sha256 "be080071a34b91e755c36754496bc6020263c0ee333f7d4f1bd331c4024d57f1"
    end
    on_intel do
      url "https://github.com/gowizzard/gitte/releases/download/v0.4.0/gitte-0.4.0-x86_64-linux.tar.gz"
      sha256 "85507284e1bf5b3d60d694ca6a71bcf1db1e6c129a0cb391370c0387d60e20a4"
    end
  end

  def install
    bin.install "gitte"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gitte --version")
  end
end

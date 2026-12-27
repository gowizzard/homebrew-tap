class Gitte < Formula
  desc "Simple Git client for the terminal"
  homepage "https://github.com/gowizzard/gitte"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gowizzard/gitte/releases/download/v0.1.0/gitte-0.1.0-aarch64-macos.tar.gz"
      sha256 "bc673291c9b695f86f5db7836829afb5b1b6dfe6893527b9a8e5579911950b8f"
    end
    on_intel do
      url "https://github.com/gowizzard/gitte/releases/download/v0.1.0/gitte-0.1.0-x86_64-macos.tar.gz"
      sha256 "8a213805ab88425e7989d69d2070aaaf90ac43eca4762fa1631a664d3a00e61c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gowizzard/gitte/releases/download/v0.1.0/gitte-0.1.0-aarch64-linux.tar.gz"
      sha256 "639fdc09265ea493b65030db294e53ef243d86617c9fa3023a1bacc89d762ae3"
    end
    on_intel do
      url "https://github.com/gowizzard/gitte/releases/download/v0.1.0/gitte-0.1.0-x86_64-linux.tar.gz"
      sha256 "ef5c5f4b5585b10bfec8eebe1b8ad3e27b3878da8ea570ed135c51e834514b1c"
    end
  end

  def install
    bin.install "gitte"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gitte --version")
  end
end

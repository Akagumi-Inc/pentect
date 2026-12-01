class Pentect < Formula
  desc "Local secret masking boundary for AI agents"
  homepage "https://github.com/Akagumi-Inc/pentect"
  version "0.0.102"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Akagumi-Inc/pentect/releases/download/v0.0.102/pentect-macos-aarch64"
      sha256 "1e71892ffe6f83abd9f8cf9c98001157f44818ab98a9671f1e2eabf4255c56b6"
    end
    on_intel do
      url "https://github.com/Akagumi-Inc/pentect/releases/download/v0.0.102/pentect-macos-x86_64"
      sha256 "bf39daf392f6993d5e23f7cebec3f4653ee436b438b1915f4750a250354e438a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Akagumi-Inc/pentect/releases/download/v0.0.102/pentect-linux-aarch64"
      sha256 "0119e10c6ac2a11197e271ed8145cdebc34caf77b46320a826bd9e80ffa1cf49"
    end
    on_intel do
      url "https://github.com/Akagumi-Inc/pentect/releases/download/v0.0.102/pentect-linux-x86_64"
      sha256 "d2e7e9f8c987c98eb711a3066f827beca76c4833e31b00c3d3cdcad8226e5654"
    end
  end

  def install
    binary = Dir["pentect-*"].first
    bin.install binary => "pentect"
    (bin/".pentect-managed-install.json").write <<~JSON
      {"version":1,"manager":"homebrew","update":"brew upgrade Akagumi-Inc/pentect/pentect","uninstall":"brew uninstall Akagumi-Inc/pentect/pentect"}
    JSON
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pentect version")
  end
end

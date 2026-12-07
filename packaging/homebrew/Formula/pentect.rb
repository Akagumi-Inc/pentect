class Pentect < Formula
  desc "Local secret masking boundary for AI agents"
  homepage "https://github.com/Akagumi-Inc/pentect"
  version "0.0.103"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Akagumi-Inc/pentect/releases/download/v0.0.103/pentect-macos-aarch64"
      sha256 "2f1685fe9f3d9133b03d6951d30371028e5c473dfd2622b2c44ff8efacbf4ee0"
    end
    on_intel do
      url "https://github.com/Akagumi-Inc/pentect/releases/download/v0.0.103/pentect-macos-x86_64"
      sha256 "fb9f41e5921dbaf33b9234a75508c364319a0524e64ceefcc61e590455a8278c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Akagumi-Inc/pentect/releases/download/v0.0.103/pentect-linux-aarch64"
      sha256 "2f152e37723a34f5d51be9e44e201cc28a0edb380fefb712d0a78d147d8439ac"
    end
    on_intel do
      url "https://github.com/Akagumi-Inc/pentect/releases/download/v0.0.103/pentect-linux-x86_64"
      sha256 "8ccac3e5d8776c89c8d5d3076f70036800e08f61159ac7ceff25bf1f3429b84a"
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

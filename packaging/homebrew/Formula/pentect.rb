class Pentect < Formula
  desc "Local secret masking boundary for AI agents"
  homepage "https://github.com/Akagumi-Inc/pentect"
  version "0.0.104"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Akagumi-Inc/pentect/releases/download/v0.0.104/pentect-macos-aarch64"
      sha256 "087472850671f95906f9e50511e40b781df39f224bf46fa099b7bc0029736da8"
    end
    on_intel do
      url "https://github.com/Akagumi-Inc/pentect/releases/download/v0.0.104/pentect-macos-x86_64"
      sha256 "10236d007e7ae7eff6204e5908720a141ae54716e69f6a1ae4df25407d99446d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Akagumi-Inc/pentect/releases/download/v0.0.104/pentect-linux-aarch64"
      sha256 "980ab7c9f69494f0f3349c922ca3316da581aca3eb51ce19c9afb9beac1b2ff2"
    end
    on_intel do
      url "https://github.com/Akagumi-Inc/pentect/releases/download/v0.0.104/pentect-linux-x86_64"
      sha256 "9d2905db457ee91e26e4fcab6e76f570bd07dffdb0e92620c5f0a3cb7a767b87"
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

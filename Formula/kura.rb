class Kura < Formula
  desc "Declarative macOS-native backup CLI for dotfiles and configs"
  homepage "https://github.com/EndlessTrax/kura"
  version "0.1.0"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/EndlessTrax/kura/releases/download/v0.1.0/kura_0.1.0_darwin_arm64.tar.gz"
    sha256 "ARM64_SHA256_HERE"
  end

  on_intel do
    url "https://github.com/EndlessTrax/kura/releases/download/v0.1.0/kura_0.1.0_darwin_amd64.tar.gz"
    sha256 "AMD64_SHA256_HERE"
  end

  def install
    bin.install "kura"
    generate_completions_from_executable(bin/"kura", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kura version")
  end
end
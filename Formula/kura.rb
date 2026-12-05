class Kura < Formula
  desc "Declarative macOS-native backup CLI for dotfiles and configs"
  homepage "https://github.com/EndlessTrax/kura"
  version "0.1.0"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/EndlessTrax/kura/releases/download/v0.1.0/kura_0.1.0_darwin_arm64.tar.gz"
    sha256 "41be2ee02fcd9941433e7f00ab38c6a678beb031d4f4af0c8a120857c9cd0149"
  end

  on_intel do
    url "https://github.com/EndlessTrax/kura/releases/download/v0.1.0/kura_0.1.0_darwin_amd64.tar.gz"
    sha256 "7a1f67b12e3aca5717983d057b16e6f6629ed0d02ffb095000bb897b1f605952"
  end

  def install
    bin.install "kura"
    generate_completions_from_executable(bin/"kura", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kura version")
  end
end

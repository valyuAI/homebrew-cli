class Valyu < Formula
  desc "The search CLI for knowledge workers"
  homepage "https://github.com/valyuAI/valyu-cli"
  version "1.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/valyuAI/valyu-cli/releases/download/v1.5.0/valyu-darwin-arm64.tar.gz"
      sha256 "e16274f17a7309cca927cf0bbd96e810a52bcc9f65f93d7fab295f266a65e897"
    else
      url "https://github.com/valyuAI/valyu-cli/releases/download/v1.5.0/valyu-darwin-x64.tar.gz"
      sha256 "106d7e4a7505be628aa7af873bb2dd8866e282ec7141026a478cfe2cdad664c9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/valyuAI/valyu-cli/releases/download/v1.5.0/valyu-linux-arm64.tar.gz"
      sha256 "374a5ad2b61a1930f3f68a91cc560f4cc6cbd5dfb21c31c8147567618f8c2ef8"
    else
      url "https://github.com/valyuAI/valyu-cli/releases/download/v1.5.0/valyu-linux-x64.tar.gz"
      sha256 "f225dc5b76406eee58f03a308ef9ec5199933220cd62f1cf501f09043f95b139"
    end
  end

  def install
    bin.install "valyu"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/valyu --version")
  end
end

class Valyu < Formula
  desc "The search CLI for knowledge workers"
  homepage "https://github.com/valyuAI/valyu-cli"
  version "1.5.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/valyuAI/valyu-cli/releases/download/v1.5.1/valyu-darwin-arm64.tar.gz"
      sha256 "f3424a516adf57257213307dadb08a6d59c5c774ad08d66b4abf019feb2bf9c3"
    else
      url "https://github.com/valyuAI/valyu-cli/releases/download/v1.5.1/valyu-darwin-x64.tar.gz"
      sha256 "f72963ca48116b327939f0c75f3d61068b0267d7aa58c8dfcf7e2eb14bed34f6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/valyuAI/valyu-cli/releases/download/v1.5.1/valyu-linux-arm64.tar.gz"
      sha256 "66e05e36ed8fcc082f9d606618ac71805025eec6e8e21aa6ebfa83364922b754"
    else
      url "https://github.com/valyuAI/valyu-cli/releases/download/v1.5.1/valyu-linux-x64.tar.gz"
      sha256 "485c845ebb665a79f125ea4d009069b3ed6bea09d3988e3b974eb1b0a2a492b5"
    end
  end

  def install
    bin.install "valyu"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/valyu --version")
  end
end

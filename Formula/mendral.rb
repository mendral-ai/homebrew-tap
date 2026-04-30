class Mendral < Formula
  desc "CLI for Mendral — AI-powered software delivery insights"
  homepage "https://github.com/mendral-ai/mendral-cli"
  version "v0.2.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mendral-ai/mendral-cli/releases/download/v0.2.0/mendral-darwin-arm64.tar.gz"
      sha256 "c5cc6e82c2998149ba0dad260cfe125d3a1c35491e04c309884357f4c018dba2"
    else
      url "https://github.com/mendral-ai/mendral-cli/releases/download/v0.2.0/mendral-darwin-amd64.tar.gz"
      sha256 "56140a198433cfc81389bb7b2e881dd6f02883b396d47eb34462bc3f1adafe15"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mendral-ai/mendral-cli/releases/download/v0.2.0/mendral-linux-arm64.tar.gz"
      sha256 "21c43697035b4c88d8b399f6da9192a349f59c5e6a7f485958052f9eba17b3fe"
    else
      url "https://github.com/mendral-ai/mendral-cli/releases/download/v0.2.0/mendral-linux-amd64.tar.gz"
      sha256 "c1efd0dfb142200e59f4ad576b01a8c9c843057b930b44832ec3a4b53ea9d194"
    end
  end

  def install
    bin.install "mendral"
  end

  test do
    assert_match "Mendral CLI", shell_output("#{bin}/mendral --help")
  end
end

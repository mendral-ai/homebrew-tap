class Mendral < Formula
  desc "CLI for Mendral — AI-powered software delivery insights"
  homepage "https://github.com/mendral-ai/mendral-cli"
  version "v0.1.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mendral-ai/mendral-cli/releases/download/v0.1.1/mendral-darwin-arm64.tar.gz"
      sha256 "ce4b40b707ea69eaa2d547b475e9e56cc0d3bb9fc636e63e7d28346012a77342"
    else
      url "https://github.com/mendral-ai/mendral-cli/releases/download/v0.1.1/mendral-darwin-amd64.tar.gz"
      sha256 "ba6668e6bd79ef7303c388d6e9601bf24fab57c91b1cf52301a40598658d748b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mendral-ai/mendral-cli/releases/download/v0.1.1/mendral-linux-arm64.tar.gz"
      sha256 "5b93ba73e61edf18f436dc2875e4a28c5d7c5571325415dd3d6f4e2ff4c2d9fd"
    else
      url "https://github.com/mendral-ai/mendral-cli/releases/download/v0.1.1/mendral-linux-amd64.tar.gz"
      sha256 "1ae008419af71f6c121f8dcae84b8bbb611d166e59c8ecece8915a47d9227325"
    end
  end

  def install
    bin.install "mendral"
  end

  test do
    assert_match "Mendral CLI", shell_output("#{bin}/mendral --help")
  end
end

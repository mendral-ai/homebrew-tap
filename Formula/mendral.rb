class Mendral < Formula
  desc "CLI for Mendral — AI-powered software delivery insights"
  homepage "https://github.com/mendral-ai/mendral-cli"
  version "v0.1.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mendral-ai/mendral-cli/releases/download/v0.1.0/mendral-darwin-arm64.tar.gz"
      sha256 "8a79ad2fdad2b611a5150588a3ef8f0a115ee7158bf635dfce2dcb07b8debcde"
    else
      url "https://github.com/mendral-ai/mendral-cli/releases/download/v0.1.0/mendral-darwin-amd64.tar.gz"
      sha256 "a1bad4d4424e9da1dd857672bc07cfa762ae153623a814278d73cb3736fa955b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mendral-ai/mendral-cli/releases/download/v0.1.0/mendral-linux-arm64.tar.gz"
      sha256 "140411beb873a63885aaf05d44bef5686eaa165949385736edac587a35048342"
    else
      url "https://github.com/mendral-ai/mendral-cli/releases/download/v0.1.0/mendral-linux-amd64.tar.gz"
      sha256 "c190092ef92b98aa256b6865c767385ee909b1daac5ef195f33959db972f07f6"
    end
  end

  def install
    bin.install "mendral"
  end

  test do
    assert_match "Mendral CLI", shell_output("#{bin}/mendral --help")
  end
end

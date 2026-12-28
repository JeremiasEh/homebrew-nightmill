class Nightmill < Formula
  desc "Command line for nightmill: follow tickets and runs, and decide gates"
  homepage "https://nightmill.io"
  url "https://github.com/JeremiasEh/nightmill/releases/download/v0.9.0/nightmill-cli-0.9.0.tar.gz"
  sha256 "10d427c365ca1b295d2fe4357864d8513da0c71dc8a5508a4e41fa9426c6c36e"
  license "Apache-2.0"

  depends_on "node"

  def install
    libexec.install "dist", "package.json"
    bin.install_symlink libexec/"dist/bin.js" => "nightmill"
  end

  test do
    assert_equal "0.9.0", shell_output("#{bin}/nightmill --version").strip
  end
end

class Nightmill < Formula
  desc "Command line for nightmill: follow tickets and runs, and decide gates"
  homepage "https://nightmill.io"
  url "https://github.com/JeremiasEh/nightmill/releases/download/v0.8.0/nightmill-cli-0.8.0.tar.gz"
  sha256 "6bcee7b610f1f4b0309dbb9c8fe8fde4de8560effc7b4f047f264d32a1624c72"
  license "Apache-2.0"

  depends_on "node"

  def install
    libexec.install "dist", "package.json"
    bin.install_symlink libexec/"dist/bin.js" => "nightmill"
  end

  test do
    assert_equal "0.8.0", shell_output("#{bin}/nightmill --version").strip
  end
end

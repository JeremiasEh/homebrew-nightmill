class Nightmill < Formula
  desc "Command line for nightmill: follow tickets and runs, and decide gates"
  homepage "https://nightmill.io"
  url "https://github.com/JeremiasEh/nightmill/releases/download/v0.10.0/nightmill-cli-0.10.0.tar.gz"
  sha256 "ffe03ca595f75415f44477d6daa2e3abdf0de4a387d330f863ea66ac30500fdf"
  license "Apache-2.0"

  depends_on "node"

  def install
    libexec.install "dist", "package.json"
    bin.install_symlink libexec/"dist/bin.js" => "nightmill"
  end

  test do
    assert_equal "0.10.0", shell_output("#{bin}/nightmill --version").strip
  end
end

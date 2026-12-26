class Nightmill < Formula
  desc "Command line for nightmill: follow tickets and runs, and decide gates"
  homepage "https://nightmill.io"
  url "https://github.com/JeremiasEh/nightmill/releases/download/v0.7.0/nightmill-cli-0.7.0.tar.gz"
  sha256 "da9fb67ac364ab4f88a83984aa9a5d71e45f6460f15b05572ecde7e75d137ded"
  license "Apache-2.0"

  depends_on "node"

  def install
    libexec.install "dist", "package.json"
    bin.install_symlink libexec/"dist/bin.js" => "nightmill"
  end

  test do
    assert_equal "0.7.0", shell_output("#{bin}/nightmill --version").strip
  end
end

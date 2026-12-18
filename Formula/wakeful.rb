class Wakeful < Formula
  desc "Prevent automatic sleep and gracefully handle manual sleep by sending SIGINT to child processes"
  homepage "https://github.com/sunknudsen/wakeful"
  url "https://github.com/sunknudsen/wakeful/archive/refs/tags/v2.0.0.tar.gz"
  sha256 "84bbd0ec1bf91acef83ca508e79639df1012bc3a547ebdba7d7345e27a8b5fea"
  license "MIT"

  depends_on macos: :sequoia

  def install
    system "swift", "build", "--configuration", "release", "--disable-sandbox"
    bin.install ".build/release/wakeful"
  end

  test do
    assert_match "Wakeful 2.0.0", shell_output("#{bin}/wakeful --version")
  end
end
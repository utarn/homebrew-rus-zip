class RusZip < Formula
  desc "Cross-platform compression suite powered by Tar+Zstandard (.zrus)"
  homepage "https://github.com/utarn/rus-zip"
  version "1.0.20"
  license "Proprietary"

  on_macos do
    # Apple Silicon only — Intel (osx-x64) builds are discontinued.
    url "https://github.com/utarn/rus-zip/releases/download/v1.0.20/rus-zip-cli-osx-arm64.zip"
    sha256 "66e72d183fefc76a64fe088dfa394aef0737d149d7bc9914c88d95a6f831ee4e"
  end

  on_linux do
    url "https://github.com/utarn/rus-zip/releases/download/v1.0.20/rus-zip-cli-linux-x64"
    sha256 "d2fe881986d23d8dcbb9b3d67d82ed0a12856c6d31c10bb17217e3a903d0460e"
  end

  def install
    if OS.mac?
      bin.install "rus-zip"
    else
      bin.install "rus-zip-cli-linux-x64" => "rus-zip"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rus-zip --version")
  end
end

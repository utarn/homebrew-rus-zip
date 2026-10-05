class RusZip < Formula
  desc "Cross-platform compression suite powered by Tar+Zstandard (.zrus)"
  homepage "https://github.com/utarn/rus-zip"
  version "1.0.15"
  license "Proprietary"

  on_macos do
    # Apple Silicon only — Intel (osx-x64) builds are discontinued.
    url "https://github.com/utarn/rus-zip/releases/download/v1.0.15/rus-zip-cli-osx-arm64.zip"
    sha256 "35171a9f36a743d486a2f54d05f7b4f3dae12269b83404abd2dd085752e86a49"
  end

  on_linux do
    url "https://github.com/utarn/rus-zip/releases/download/v1.0.15/rus-zip-cli-linux-x64"
    sha256 "38cb8874af94bbfe20ef69e139ae269611df94c4214cae9995caacf360b073a1"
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

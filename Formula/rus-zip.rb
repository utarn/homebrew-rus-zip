class RusZip < Formula
  desc "Cross-platform compression suite powered by Tar+Zstandard (.zrus)"
  homepage "https://github.com/utarn/rus-zip"
  version "1.0.19"
  license "Proprietary"

  on_macos do
    # Apple Silicon only — Intel (osx-x64) builds are discontinued.
    url "https://github.com/utarn/rus-zip/releases/download/v1.0.19/rus-zip-cli-osx-arm64.zip"
    sha256 "f80f1112b4696fb5a1d681bf20eb8387759ec7a46055a9465eaf3d14c3102435"
  end

  on_linux do
    url "https://github.com/utarn/rus-zip/releases/download/v1.0.19/rus-zip-cli-linux-x64"
    sha256 "7e8fba9da40186905564606b6f0a2768f92436ba1867ef9e21411e63a9162943"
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

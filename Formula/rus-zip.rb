class RusZip < Formula
  desc "Cross-platform compression suite powered by Tar+Zstandard (.zrus)"
  homepage "https://github.com/utarn/rus-zip"
  version "1.0.23"
  license "Proprietary"

  on_macos do
    # Apple Silicon only — Intel (osx-x64) builds are discontinued.
    url "https://github.com/utarn/rus-zip/releases/download/v1.0.23/rus-zip-cli-osx-arm64.zip"
    sha256 "09a88b80be5418bfd8a6a6d92c4f9da87b70d5160a0851e49edd66b9b8fc0ab1"
  end

  on_linux do
    url "https://github.com/utarn/rus-zip/releases/download/v1.0.23/rus-zip-cli-linux-x64"
    sha256 "1cc9dee1f94cd9de773884f9e2645f7688428b39eb996468d4714767fc8f27d2"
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

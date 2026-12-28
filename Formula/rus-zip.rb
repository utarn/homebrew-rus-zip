class RusZip < Formula
  desc "Cross-platform compression suite powered by Tar+Zstandard (.zrus)"
  homepage "https://github.com/utarn/rus-zip"
  version "1.0.24"
  license "Proprietary"

  on_macos do
    # Apple Silicon only — Intel (osx-x64) builds are discontinued.
    url "https://github.com/utarn/rus-zip/releases/download/v1.0.24/rus-zip-cli-osx-arm64.zip"
    sha256 "cd95b7a57834d47bb619839fd6c9ed5393a47f74914ed9eeeaed8afc1d4a8321"
  end

  on_linux do
    url "https://github.com/utarn/rus-zip/releases/download/v1.0.24/rus-zip-cli-linux-x64"
    sha256 "4cc3f390245644bf502af1799e47bfd2309424dbe0d65b60a4472809b9acabc7"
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

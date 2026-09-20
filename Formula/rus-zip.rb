class RusZip < Formula
  desc "Cross-platform compression suite powered by Tar+Zstandard (.zrus)"
  homepage "https://github.com/utarn/rus-zip"
  version "1.0.12"
  license "Proprietary"

  on_macos do
    # Apple Silicon only — Intel (osx-x64) builds are discontinued.
    url "https://github.com/utarn/rus-zip/releases/download/v1.0.12/rus-zip-cli-osx-arm64.zip"
    sha256 "54897bfff35ff8a2e1a8edf99723f869f703f3941d8225a062eef640d720ba90"
  end

  on_linux do
    url "https://github.com/utarn/rus-zip/releases/download/v1.0.12/rus-zip-cli-linux-x64"
    sha256 "9f51f25abdab3c2a8b1a210e858c5e1a22109eac50ce63752c788eb47099a7e7"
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

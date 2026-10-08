class RusZip < Formula
  desc "Cross-platform compression suite powered by Tar+Zstandard (.zrus)"
  homepage "https://github.com/utarn/rus-zip"
  version "1.0.16"
  license "Proprietary"

  on_macos do
    # Apple Silicon only — Intel (osx-x64) builds are discontinued.
    url "https://github.com/utarn/rus-zip/releases/download/v1.0.16/rus-zip-cli-osx-arm64.zip"
    sha256 "0afebee780e76e27c3f21b1a6a1cd0f45f0253dddc89b058f7d06cd593af8549"
  end

  on_linux do
    url "https://github.com/utarn/rus-zip/releases/download/v1.0.16/rus-zip-cli-linux-x64"
    sha256 "74085c0d3919bbc97dcbb79ffe0b0b79f3eb23bd76d39a5edb1ced507c733738"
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

# Homebrew formula template for rewindfs.
# scripts/release.sh renders this into dist/rewindfs.rb, filling in the
# release URL, tarball sha256 and version below. Publish the rendered file as
# Formula/rewindfs.rb in the homebrew-tap repository (jeonjw85/homebrew-tap).
class Rewindfs < Formula
  desc "Copy-on-write folder snapshot CLI for macOS, Windows and Linux (rewind)"
  homepage "https://github.com/jeonjw85/rewindfs"
  url "https://github.com/jeonjw85/rewindfs/releases/download/v0.3.1/rewindfs-v0.3.1-macos-universal.tar.gz"
  sha256 "caa13b816c7e0c4831512a55ad61fa9c59416e28439332a9c4654d7fd9113e39"
  version "0.3.1"
  license "MIT"

  depends_on macos: :ventura

  # The release tarball ships a universal binary (arm64 + x86_64), so no
  # on_arm / on_intel split is needed.
  def install
    bin.install "rewind"
  end

  test do
    assert_match "rewind #{version}", shell_output("#{bin}/rewind --version")
  end
end

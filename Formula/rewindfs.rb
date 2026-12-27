# Homebrew formula template for rewindfs.
# scripts/release.sh renders this into dist/rewindfs.rb, filling in the
# release URL, tarball sha256 and version below. Publish the rendered file as
# Formula/rewindfs.rb in the homebrew-tap repository (jeonjw85/homebrew-tap).
class Rewindfs < Formula
  desc "Copy-on-write folder snapshot CLI for macOS, Windows and Linux (rewind)"
  homepage "https://github.com/jeonjw85/rewindfs"
  url "https://github.com/jeonjw85/rewindfs/releases/download/v0.3.0/rewindfs-v0.3.0-macos-universal.tar.gz"
  sha256 "bb1f364172db740e9a86522e96d9190bab23ec117486443dc014ac323c793efb"
  version "0.3.0"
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

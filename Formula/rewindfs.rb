# Homebrew formula template for rewindfs.
# scripts/release.sh renders this into dist/rewindfs.rb, filling in the
# release URL, tarball sha256 and version below. Publish the rendered file as
# Formula/rewindfs.rb in the homebrew-tap repository (jeonjw85/homebrew-tap).
class Rewindfs < Formula
  desc "APFS snapshot checkpoints for your folder (CLI: rewind)"
  homepage "https://github.com/jeonjw85/rewindfs"
  url "https://github.com/jeonjw85/rewindfs/releases/download/v0.2.0/rewindfs-v0.2.0-macos-universal.tar.gz"
  sha256 "22aba469511e4a86b9c003bc368ba1cce257c25608bca292fce79d304a1fabcf"
  version "0.2.0"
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

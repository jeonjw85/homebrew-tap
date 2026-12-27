# Homebrew formula template for rewindfs.
# scripts/release.sh renders this into dist/rewindfs.rb, filling in the
# release URL, tarball sha256 and version below. Publish the rendered file as
# Formula/rewindfs.rb in the homebrew-tap repository (jeonjw85/homebrew-tap).
class Rewindfs < Formula
  desc "APFS snapshot checkpoints for your folder (CLI: rewind)"
  homepage "https://github.com/jeonjw85/rewindfs"
  url "https://github.com/jeonjw85/rewindfs/releases/download/v0.2.1/rewindfs-v0.2.1-macos-universal.tar.gz"
  sha256 "c598133af998954198f394e3ece160b4eb25b8c03ae3563735de3d1073272c92"
  version "0.2.1"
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

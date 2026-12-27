# Homebrew formula template for rewindfs.
# scripts/release.sh renders this into dist/rewindfs.rb, filling in the
# release URL, tarball sha256 and version below. Publish the rendered file as
# Formula/rewindfs.rb in the homebrew-tap repository (jeonjw85/homebrew-tap).
class Rewindfs < Formula
  desc "APFS snapshot checkpoints for your folder (CLI: rewind)"
  homepage "https://github.com/jeonjw85/rewindfs"
  url "https://github.com/jeonjw85/rewindfs/releases/download/v0.1.0/rewindfs-v0.1.0-macos-universal.tar.gz"
  sha256 "03e03cc45c45b8f6f10b6eac44f071a772a575ec9757ac377711b5e562d1fd9e"
  version "0.1.0"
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

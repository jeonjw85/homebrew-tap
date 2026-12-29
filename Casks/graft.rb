cask "graft" do
  version "0.3.0"
  sha256 "2d6bfb4f1f9176ca35709064aa77b00199e26fb2cadf0246a2d03c46fdc3ce69"

  url "https://github.com/jeonjw85/Graft/releases/download/v#{version}/Graft-#{version}.dmg",
      verified: "github.com/jeonjw85/Graft/"
  name "Graft"
  desc "LAN-only continuity between macOS and Android for files, clipboard, and alerts"
  homepage "https://github.com/jeonjw85/Graft"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Graft.app"

  zap trash: [
    "~/Library/Application Support/Graft",
    "~/Library/Preferences/kr.jjw.graft.mac.plist",
  ]

  caveats <<~EOS
    Graft is ad-hoc signed and not notarized. If macOS blocks the first launch:
      xattr -dr com.apple.quarantine /Applications/Graft.app
    Or open System Settings -> Privacy & Security -> Open Anyway.
  EOS
end

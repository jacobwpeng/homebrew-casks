cask "cursor-cli" do
  arch arm: "arm64", intel: "x64"

  version "2026.12.01-2cce722"
  sha256 arm64_linux:  "b0e67e5c4d0c3f21b2d3971be5eec0bb48b8ef8bb1dfd40b88160988c30c4be1",
         x86_64_linux: "c4eb58806b21affc0e84f52501f3429c5acc3c7d9307282e7924f16975396cb6"

  url "https://downloads.cursor.com/lab/#{version}/linux/#{arch}/agent-cli-package.tar.gz"
  name "Cursor CLI"
  desc "Command-line agent for Cursor"
  homepage "https://cursor.com/"

  livecheck do
    url "https://cursor.com/install"
    regex(%r{downloads\.cursor\.com/lab/v?(\d+(?:[.-]\d+)+(?:[._-]\h+)?)/}i)
  end

  depends_on :linux

  binary "dist-package/cursor-agent", target: "cursor-agent"

  zap trash: [
    "~/.cache/cursor-compile-cache",
    "~/.config/cursor-agent",
    "~/.local/share/cursor-agent",
  ]
end

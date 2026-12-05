cask "cursor-cli" do
  arch arm: "arm64", intel: "x64"

  version "2026.12.04-3564be9"
  sha256 arm64_linux:  "53792978c23e6fdd50f7153908a3e0a4afa41d861026c16fd745959eaaf5ee44",
         x86_64_linux: "49a6a2d2c1aa87ad1156d1e639bdefc679c698e90191f7ef591803824063bc68"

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

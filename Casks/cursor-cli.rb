cask "cursor-cli" do
  arch arm: "arm64", intel: "x64"

  version "2026.12.02-8b70b6c"
  sha256 arm64_linux:  "716f0f243dc10201a239497494eafbefeabed5b7ec6d78e72235c2bb20a4d933",
         x86_64_linux: "bdc477a892e6547e905cf4b3bbaca5fcd2c5883f60bff15af97eeb7a740d3553"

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

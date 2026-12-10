cask "cursor-cli" do
  arch arm: "arm64", intel: "x64"

  version "2026.12.10-878bda3"
  sha256 arm64_linux:  "7bbcc2c2a3841e71bcab95ea8f209a9ab2b6fd3d6058ec108205b2266eac4e21",
         x86_64_linux: "e825944a69de0fdc769255a6eecd45c59f803b079019113eb8c2384b9ea2fa5b"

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

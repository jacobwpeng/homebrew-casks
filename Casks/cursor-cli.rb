cask "cursor-cli" do
  arch arm: "arm64", intel: "x64"

  version "2026.12.14-b001b4d"
  sha256 arm64_linux:  "4a99db73671746d5d16e57fec9e99dfdbd3ec93b70282006f3aee45316328f7e",
         x86_64_linux: "0459f82c985ffd352d80fcdcfd0bd2eb2e7b6de430a99d18e836d4b8c0581aa0"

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

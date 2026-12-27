# frozen_string_literal: true

cask "tenslo-code" do
  version "0.2.86"
  sha256 "6af77770e19b4c100eebecf0917c95d1748074b36001bb727ef1bd589453d9b5"

  url "https://github.com/tenslo/tenslo-code-releases/releases/download/v#{version}/Tenslo.Code-#{version}-arm64.dmg",
      verified: "github.com/tenslo/tenslo-code-releases/"
  name "Tenslo Code"
  desc "Development environment for parallel coding agents on git worktrees"
  homepage "https://tenslo.com/code"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Tenslo Code.app"

  zap trash: [
    "~/Library/Application Support/Tenslo Code",
    "~/Library/Caches/com.cublya.tenslocode",
    "~/Library/Caches/com.cublya.tenslocode.ShipIt",
    "~/Library/Logs/Tenslo Code",
    "~/Library/Preferences/com.cublya.tenslocode.plist",
    "~/Library/Saved Application State/com.cublya.tenslocode.savedState",
  ]
end

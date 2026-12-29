# frozen_string_literal: true

cask "tenslo-code" do
  version "0.2.93"
  sha256 "590cb9ac467733e051d2b71168822914e1b64e091342c7fc5d7b96c19d7f460e"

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

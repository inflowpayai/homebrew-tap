cask "inflow" do
  version "0.17.0"
  arch arm: "arm64", intel: "x64"

  sha256 arm:   "58dc14b824ca94233b79ead579704409cbc03faf583ce9d8c9c3b9bef94a2457",
         intel: "2832c658db2ed4addebce5f0a10a7a7d3673508c8600460f6582aa9a36f3f571"

  url "https://github.com/inflowpayai/inflow-cli/releases/download/v#{version}/inflow-#{version}-darwin-#{arch}.zip"
  name "InFlow"
  desc "Agent enrollment and agentic payments from your machine"
  homepage "https://inflowcli.ai"

  depends_on macos: :ventura

  binary "InFlow.app/Contents/MacOS/inflow", target: "inflow"

  uninstall script: {
    executable: "#{staged_path}/InFlow.app/Contents/MacOS/inflow",
    args:       ["--daemon", "vault-stop"],
    sudo:       false,
  }
end

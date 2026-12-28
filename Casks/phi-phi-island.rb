cask "phi-phi-island" do
  version "0.1.0"
  sha256 "6dcf1b7a390c0fa398cd34b8cf4e2221554bc44e231309868f7b8f4e2ae4aa52"

  url "https://github.com/zestzero/phi-phi-island/releases/download/v#{version}/Phi-Phi-Island-#{version}-macos-arm64.zip"
  name "Phi Phi Island"
  desc "MacBook notch overlay for Now Playing and AI tool status"
  homepage "https://github.com/zestzero/phi-phi-island"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Phi Phi Island.app"

  uninstall quit: "app.phiphi.island"

  caveats <<~EOS
    Phi Phi Island is ad-hoc signed and isn't notarized. If macOS blocks the
    first launch, you can approve this app in System Settings > Privacy &
    Security > Open Anyway if you trust this source.
  EOS
end

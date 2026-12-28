cask "phi-phi-island" do
  version "0.1.2"
  sha256 "5426b6d0ccf5b51062eab4886388841e12378b43bde9702eba0fba5aa2fcaa94"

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

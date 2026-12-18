cask "hull" do
  version "0.1.1-beta.21"
  sha256 "8e16683637de34b0ccb0e96136f73e584b2648dd224f7da55e7bad4dbd75b3a4"

  url "https://github.com/drewling/hull/releases/download/v#{version}/Hull-v#{version}-macos-arm64.zip"
  name "Hull"
  desc "Run a team of AI agents from one native app"
  homepage "https://github.com/drewling/hull"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-[\w.]+)?)$/i)
    strategy :git
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Hull.app"

  zap trash: "~/Library/Application Support/Hull"

  caveats <<~EOS
    Hull releases are signed with an Apple Development certificate and are not
    notarized yet, so macOS may block the first launch. Read
      https://github.com/drewling/hull/blob/main/docs/usage.md#download-and-start
    before opening it.
  EOS
end

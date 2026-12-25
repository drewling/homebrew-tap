cask "hull" do
  version "0.1.1-beta.58"
  sha256 "bf7a3dc487be1cdba90c7addc7bb5ab98257275378c89635656eb3bb19861907"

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

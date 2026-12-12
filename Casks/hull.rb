cask "hull" do
  version "0.1.0-alpha.31"
  sha256 "e752790bb08a933d27f7d6ff7d288d63160d38fe30be9b943d146195f74684df"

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

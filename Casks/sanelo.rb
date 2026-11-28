cask "sanelo" do
  version "46"
  sha256 "a640e8dbda50d9ba5d78c2aa5ed1b729455758df3a28d06f476453224ad16211"

  url "https://github.com/AetosStore/Sanelo/releases/download/v#{version}/Sanelo-#{version}.dmg"
  name "Sanelo"
  desc "On-device dictation that transcribes speech and pastes it into the focused app"
  homepage "https://sanelo.app/"

  livecheck do
    url :url
    strategy :github_latest
    regex(/^v?(\d+(?:\.\d+)*)$/i)
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Sanelo.app"

  uninstall quit: "pro.aetos.sanelo"

  zap trash: [
    "~/Library/Application Support/Sanelo",
    "~/Library/Logs/Sanelo.log",
    "~/Library/Preferences/pro.aetos.sanelo.plist",
    "~/Library/Saved Application State/pro.aetos.sanelo.savedState",
  ]

  caveats <<~EOS
    Sanelo needs a licence key before it will start dictating.

    It is free during the founding period. Check out at 0,00 EUR and the key
    arrives by email:

      https://store.aetos.pro/product/sanelo-for-mac/

    Then open Sanelo from the menu bar and choose "Licence..." to enter it.

    The speech model is included in the app. First launch downloads the
    transcript cleanup model, about 1.8 GB. After that Sanelo transcribes
    locally and no audio leaves the Mac.
  EOS
end

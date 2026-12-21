cask "brewstore" do
  version "1.4.0"
  sha256 "e49acfd94434bc678cd57786de952f64b6e3e8d2f3969da8d10767c5265ae907"

  url "https://github.com/manishvagh/BrewStore-by-Manish-Vagh/releases/download/v#{version}/BrewStore-#{version}-arm64.dmg"
  name "BrewStore"
  desc "App Store–style GUI for Homebrew"
  homepage "https://brewstore.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "BrewStore.app"

  # Unsigned build — clear Gatekeeper quarantine so first launch works.
  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-cr", "{{appdir}}/BrewStore.app"]
  end

  zap trash: [
    "~/Library/Application Support/BrewStore",
    "~/Library/Preferences/app.manishvagh.brewstore.plist",
    "~/Library/Saved Application State/app.manishvagh.brewstore.savedState",
  ]

  caveats <<~EOS
    BrewStore is unsigned (no Apple Developer ID). The cask clears quarantine
    on install. If macOS still blocks it, right-click Open, or run:
      xattr -cr #{appdir}/BrewStore.app
  EOS
end

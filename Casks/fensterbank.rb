# Homebrew-Cask für den eigenen Tap 7hdmm9pp2w-code/homebrew-tap (Repo „homebrew-tap“).
# Installation: brew tap 7hdmm9pp2w-code/tap && brew trust 7hdmm9pp2w-code/tap && brew install --cask fensterbank
# Version und Prüfsumme kommen aus Fensterbank-<Version>.zip.sha256 des Releases.
cask "fensterbank" do
  version "0.1.1"
  sha256 "16bb3030364b168a9032fbae2a9e9651c025dc41caec86d65da6aa69bcee0a01"

  url "https://github.com/7hdmm9pp2w-code/fensterbank/releases/download/v#{version}/Fensterbank-#{version}.zip"
  name "Fensterbank"
  desc "Finder-Fenster samt Tabs über einen Knopf in der Finder-Symbolleiste sichern"
  homepage "https://github.com/7hdmm9pp2w-code/fensterbank"

  depends_on :macos

  app "Fensterbank.app"

  # Ad-hoc-signiert (keine Apple-Developer-ID): Quarantäne entfernen, sonst blockiert macOS den Start
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Fensterbank.app"],
        writable_paths: ["{{appdir}}/Fensterbank.app"]
  end

  uninstall quit: "io.github.7hdmm9pp2w-code.fensterbank"

  zap trash: [
    "~/Library/Application Support/Fensterbank",
    "~/Library/Containers/io.github.7hdmm9pp2w-code.fensterbank.FinderSync",
    "~/Library/Preferences/io.github.7hdmm9pp2w-code.fensterbank.plist",
  ]

  caveats <<~EOS
    Fensterbank einmal öffnen und im Fenster bei „Finder-Knopf ist ausgeschaltet“
    auf „Einschalten …“ klicken. Steht der Knopf danach nicht in der Finder-Symbolleiste:
    im Finder „Darstellung › Symbolleiste anpassen …“ wählen und Fensterbank hineinziehen.
  EOS
end

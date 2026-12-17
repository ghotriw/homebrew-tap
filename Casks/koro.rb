cask "koro" do
  version "1.2.0"
  sha256 "8a9ba8c2ca5fa1ab8f1bd4c6ada52168f3cd27114af72db15a16257363ff438a"

  url "https://github.com/ghotriw/koro/releases/download/v#{version}/Koro-#{version}-macos.zip"
  name "Koro"
  desc "Transcript player"
  homepage "https://github.com/ghotriw/koro"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Koro.app"

  # The app is ad-hoc signed, not notarized: drop the quarantine flag so it opens right away.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Koro.app"]
  end

  zap trash: [
    "~/Library/Containers/ghotriw.Koro",
    "~/Library/Preferences/ghotriw.Koro.plist",
    "~/Library/Saved Application State/ghotriw.Koro.savedState",
  ]

  caveats <<~EOS
    Koro is ad-hoc signed and not notarized; the installer removed its quarantine flag.
  EOS
end

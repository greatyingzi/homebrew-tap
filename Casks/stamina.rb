cask "stamina" do
  version "0.2.16"
  sha256 "f9d636f01aeac7c0320f31e9933f8709a4c00907801f7057b5f72d9a93a049b2"

  url "https://github.com/greatyingzi/stamina/releases/download/v#{version}/Stamina-#{version}.zip"
  name "Stamina"
  desc "Menu bar app: keep awake, limit charging (85/80), control fans"
  homepage "https://github.com/greatyingzi/stamina"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Stamina.app"

  caveats <<~EOS
    Stamina is ad-hoc signed rather than notarised, so macOS quarantines it and
    the first launch needs one approval:

      xattr -dr com.apple.quarantine /Applications/Stamina.app

    After the first launch, install the shared root helper (Awake lid control,
    Charging limit, Fans) from Settings → General → Install helper… (one
    administrator password), or run:

      sudo /Applications/Stamina.app/Contents/Resources/install-helper.sh

    The installer removes the old Decaf helper/app/login item if present.
    Stamina's helper lives at /Library/LaunchDaemons/com.greatyingzi.stamina.helper.plist
    (root-owned). Uninstall steps are in the project README.

    If AlDente is installed, turn off its charge limit or quit it; only one
    charge controller should run.
  EOS

  zap trash: [
    "~/Library/Preferences/com.greatyingzi.stamina.plist",
    "~/Library/LaunchAgents/com.greatyingzi.stamina.login.plist",
    "~/Library/Application Support/Stamina",
  ]
end

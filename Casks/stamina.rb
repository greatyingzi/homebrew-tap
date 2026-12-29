cask "stamina" do
  version "0.2.17"
  sha256 "0a975fa71f2bd38f2a122a58a6f0491a9d55bc70a4d5adfbbcfaf76b586ed8a3"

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

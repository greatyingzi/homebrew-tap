cask "stamina" do
  version "0.2.12"
  sha256 "cd92b579c2787f2a0460bb663d88f9067cdcca66b73f8030935846c29ffe316e"

  url "https://github.com/greatyingzi/stamina/releases/download/v#{version}/Stamina-#{version}.zip"
  name "Stamina"
  desc "Menu bar app: External Only, 85/80 charging band, Awake, Fans"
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

    After installing/updating, install the shared root helper (wire version 4;
    Awake lid control, 85/80 charging band with CH0I discharge, Fans) from
    Settings → General → Install helper… (one administrator password), or run:

      sudo /Applications/Stamina.app/Contents/Resources/install-helper.sh

    The installer removes the old Decaf helper/app/login item if present.
    Stamina's helper lives at /Library/LaunchDaemons/com.greatyingzi.stamina.helper.plist
    (root-owned). Uninstall steps are in the project README.

    Only one charge controller should run: turn off AlDente / BatFi limits,
    Optimized Battery Charging and any macOS 26.4+ native charge limit when
    using Stamina's Charging module. External Only is OFF by default and
    requires an external display.
  EOS

  zap trash: [
    "~/Library/Preferences/com.greatyingzi.stamina.plist",
    "~/Library/LaunchAgents/com.greatyingzi.stamina.login.plist",
    "~/Library/Application Support/Stamina",
  ]
end

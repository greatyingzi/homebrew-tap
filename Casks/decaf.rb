cask "decaf" do
  version "0.1.0"
  sha256 "2d1852f4a4b531e18fa111be5f0ea71e108ed2438a05fa0ef29ce903471f42f6"

  url "https://github.com/greatyingzi/decaf/releases/download/v#{version}/Decaf-#{version}.zip"
  name "Decaf"
  desc "Menu bar keep-awake app that lets the display sleep and lock"
  homepage "https://github.com/greatyingzi/decaf"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Decaf.app"

  caveats <<~EOS
    Decaf is ad-hoc signed rather than notarised, so macOS quarantines it and
    the first launch needs one approval:

      xattr -dr com.apple.quarantine /Applications/Decaf.app

    After the first launch, install the one-time lid helper from
    Settings → Behavior → Install lid helper… (administrator password), or run:

      sudo /Applications/Decaf.app/Contents/Resources/install-helper.sh

    Uninstall: use the commands in the project README; the lid helper lives at
    /Library/LaunchDaemons/com.greatyingzi.decaf.helper.plist and is root-owned.
  EOS

  zap trash: [
    "~/Library/Preferences/com.greatyingzi.decaf.plist",
    "~/Library/LaunchAgents/com.greatyingzi.decaf.login.plist",
    "~/Library/Application Support/Decaf",
  ]
end

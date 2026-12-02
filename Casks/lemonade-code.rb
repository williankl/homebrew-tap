cask "lemonade-code" do
  arch arm: "arm64", intel: "x64"

  version "0.0.9"
  sha256 arm:   "e6ed27c2fba25c73d4af54ff4b0edb86146aac0a4a057fea0bf31879fa044d7a",
         intel: "aba168d0ea36a483cf312ea3b2cb15b70b1f51b4085a99fc1d9c663a351b2222"

  url "https://github.com/williankl/l-code/releases/download/v#{version}/Lemonade-Code-#{version}-macos-#{arch}.dmg"
  name "Lemonade Code"
  desc "Terminal IDE for reviewing work"
  homepage "https://github.com/williankl/l-code"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Lemonade Code.app"

  # Not notarized, so Gatekeeper would block the quarantined app. Cleared in staging, because
  # macOS can stop an install step from changing the app once it is installed.
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{staged_path}}/Lemonade Code.app"],
        must_succeed: false
  end

  zap trash: "~/Library/Application Support/Lemonade Code"

  caveats <<~EOS
    Lemonade Code isn't notarized by Apple. This cask removes macOS's quarantine flag from the
    app so it opens without a Gatekeeper prompt.
  EOS
end

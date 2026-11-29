cask "lemonade-code" do
  arch arm: "arm64", intel: "x64"

  version "0.0.8"
  sha256 arm:   "4338eb0a71d010baa8812f5cecc5781eecbb6a3aa69750fa40b1c55b21c56bce",
         intel: "c97a32abade4645a4c1fcf6eac7871a760d8a714f3ecbffa67d6b32a017c07ea"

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

# typed: strict
# frozen_string_literal: true

cask "hako" do
  version "0.1.0"
  sha256 "66ced8181fa3a3a0653f2f84fdd8fa6c913449cf6a1acff91d0e5008ddba993c"

  url "https://github.com/koki-develop/hako/releases/download/v0.1.0/Hako_0.1.0_aarch64.dmg"
  name "Hako"
  desc "Everyday tools in one box"
  homepage "https://github.com/koki-develop/hako"

  depends_on arch: :arm64
  depends_on :macos

  app "Hako.app"

  uninstall quit: "me.koki.hako"

  zap trash: [
    "~/Library/Caches/me.koki.hako",
    "~/Library/HTTPStorages/me.koki.hako",
    "~/Library/LaunchAgents/Hako.plist",
    "~/Library/Logs/me.koki.hako",
    "~/Library/Preferences/me.koki.hako.plist",
    "~/Library/Saved Application State/me.koki.hako.savedState",
    "~/Library/WebKit/me.koki.hako",
  ]
end

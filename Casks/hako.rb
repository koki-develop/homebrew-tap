# typed: strict
# frozen_string_literal: true

cask "hako" do
  version "0.3.0"
  sha256 "a10ea1ec94e2615f14f5c851c8b2d7986be65a16dc9ee48262774493a2dd0b25"

  url "https://github.com/koki-develop/hako/releases/download/v0.3.0/Hako_0.3.0_aarch64.dmg"
  name "Hako"
  desc "Everyday tools in one box"
  homepage "https://github.com/koki-develop/hako"

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "Hako.app"

  uninstall quit: "me.koki.hako"

  zap trash: [
    "~/Library/Application Support/me.koki.hako",
    "~/Library/Caches/me.koki.hako",
    "~/Library/HTTPStorages/me.koki.hako",
    "~/Library/LaunchAgents/Hako.plist",
    "~/Library/Logs/me.koki.hako",
    "~/Library/Preferences/me.koki.hako.plist",
    "~/Library/Saved Application State/me.koki.hako.savedState",
    "~/Library/WebKit/me.koki.hako",
  ]
end

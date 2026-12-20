# typed: strict
# frozen_string_literal: true

cask "hako" do
  version "0.2.0"
  sha256 "8675914637e730cba6610568d3257ff4298587556504a0ffbd6ae0baf4c2a6cf"

  url "https://github.com/koki-develop/hako/releases/download/v0.2.0/Hako_0.2.0_aarch64.dmg"
  name "Hako"
  desc "Everyday tools in one box"
  homepage "https://github.com/koki-develop/hako"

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

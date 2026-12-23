# typed: strict
# frozen_string_literal: true

cask "hako" do
  version "0.6.0"
  sha256 "6d3209fb2b9372e325c0aae4d7890c0408474293d727421a5923019f0537bb33"

  url "https://github.com/koki-develop/hako/releases/download/v0.6.0/Hako_0.6.0_aarch64.dmg"
  name "Hako"
  desc "Everyday tools in one box"
  homepage "https://github.com/koki-develop/hako"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Hako.app"

  uninstall quit: "me.koki.hako"

  zap login_item: "Hako",
      trash:      [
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

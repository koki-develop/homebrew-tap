# typed: strict
# frozen_string_literal: true

cask "hako" do
  version "0.4.0"
  sha256 "09cf858c972b1e4bbd60c41fbb05c5aace202e2b1f8127023eda637f8dc0ca97"

  url "https://github.com/koki-develop/hako/releases/download/v0.4.0/Hako_0.4.0_aarch64.dmg"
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

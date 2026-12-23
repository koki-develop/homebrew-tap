# typed: strict
# frozen_string_literal: true

cask "hako" do
  version "0.5.0"
  sha256 "159b1c1513e9a98d76dd0a58bccc1d6118b24f0d4b1c1d85554f84a4bd988965"

  url "https://github.com/koki-develop/hako/releases/download/v0.5.0/Hako_0.5.0_aarch64.dmg"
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

# typed: strict
# frozen_string_literal: true

cask "hako" do
  version "0.7.0"
  sha256 "2b0b15b8562b8c27c9a8e435bd4573d19f86c6817a0ce8531126b46318a7cf6f"

  url "https://github.com/koki-develop/hako/releases/download/v0.7.0/Hako_0.7.0_aarch64.dmg"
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

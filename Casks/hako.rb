# typed: strict
# frozen_string_literal: true

cask "hako" do
  version "0.32.0"
  sha256 "59a358e73525ec1f2a5f3990e807bc47ea9224193e903a26f31130f446428ec4"

  url "https://github.com/koki-develop/hako/releases/download/v0.32.0/Hako_0.32.0_aarch64.dmg"
  name "Hako"
  desc "Everyday tools in one box"
  homepage "https://github.com/koki-develop/hako"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Hako.app"

  uninstall quit:   "me.koki.hako",
            signal: [["TERM", "me.koki.hako"]]

  zap login_item: "Hako",
      script:     {
        executable:   "/usr/bin/defaults",
        args:         ["delete", "me.koki.hako"],
        must_succeed: false,
        print_stderr: false,
      },
      trash:      [
        "~/.hako/extensions",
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

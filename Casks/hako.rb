# typed: strict
# frozen_string_literal: true

cask "hako" do
  version "0.19.0"
  sha256 "e17be490cacd5d789ee212a7e8649dd430e3e94f626d9ddf1c6b3211a9898580"

  url "https://github.com/koki-develop/hako/releases/download/v0.19.0/Hako_0.19.0_aarch64.dmg"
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

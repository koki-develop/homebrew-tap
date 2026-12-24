# typed: strict
# frozen_string_literal: true

cask "hako" do
  version "0.11.0"
  sha256 "4688a766f6581c1f18fba5543f491459320fac8077e1ff1cfb70ca8ef5350d1d"

  url "https://github.com/koki-develop/hako/releases/download/v0.11.0/Hako_0.11.0_aarch64.dmg"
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

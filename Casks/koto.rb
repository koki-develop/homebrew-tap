cask "koto" do
  version "0.8.0"
  url "https://github.com/koki-develop/Koto/releases/download/v#{version}/Koto.pkg"
  sha256 "2b1324c242d6712bca0180922d1f3f0d4a5ee5f398c7f13de7d568060bfebaad"
  depends_on macos: :ventura

  name "Koto"
  desc "IME for Mac."
  homepage "https://github.com/koki-develop/Koto"

  pkg "Koto.pkg"
  uninstall pkgutil: "me.koki.inputmethod.Koto"
end

cask "token-mon" do
  version "2.6.0"
  sha256 :no_check

  url "https://github.com/hyunsooyoo-avikus/PokeTokenBar/releases/download/v#{version}/TokenMon.zip"
  name "TokenMon"
  desc "Menu bar tracker that turns AI coding usage into a growing companion"
  homepage "https://github.com/hyunsooyoo-avikus/PokeTokenBar"

  depends_on macos: ">= :sonoma"

  app "TokenMon.app"

  postflight do
    # 자체 서명(비공증) 빌드라 quarantine 이 붙으면 Gatekeeper 가 실행을 막는다.
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/TokenMon.app"]
  end

  zap trash: [
    "~/Library/Application Support/TokenMon",
    "~/Library/Logs/TokenMon.log",
    "~/Library/Logs/TokenMon.crash.log",
    "~/Library/Preferences/io.github.hyunsooyoo-avikus.tokenmon.plist",
  ]
end

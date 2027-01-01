cask "gocast" do
  version "0.6.1"
  sha256 "658dab8dd0627b7b3e70f7e0944881dbf47b80d20ce9d20140b4153e093d3fe4"

  url "https://github.com/xcc3641/gocast/releases/download/v#{version}/gocast-#{version}-arm64.dmg"
  name "Gocast"
  desc "Open-source launcher with clipboard history, notes and a floating terminal"
  homepage "https://gocast.yichenlab.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Gocast.app"
  binary "#{appdir}/Gocast.app/Contents/Resources/bin/gocast"

  # The floating terminal keeps its shells in a helper process that outlives
  # the app; stop it only when it really is Gocast's own helper.
  uninstall quit:   "com.hugo.gocast",
            script: {
              executable: "/bin/sh",
              args:       [
                "-c",
                'd="$HOME/Library/Application Support/com.hugo.gocast"; ' \
                'p=$(tr -cd 0-9 2>/dev/null < "$d/terminal-host.pid"); ' \
                '[ -n "$p" ] || exit 0; ' \
                'case "$(ps -ww -o command= -p "$p" 2>/dev/null)" in ' \
                '*"/Contents/MacOS/Gocast --terminal-host $d") kill -TERM "$p" ;; esac; ' \
                "exit 0",
              ],
            }

  zap trash: [
    "~/Library/Application Support/com.hugo.gocast",
    "~/Library/Caches/com.hugo.gocast",
    "~/Library/Logs/Gocast",
    "~/Library/Preferences/com.hugo.gocast.plist",
  ]
end

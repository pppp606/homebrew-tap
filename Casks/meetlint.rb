cask "meetlint" do
  version "0.2.1"
  sha256 "ea00949c71bc50059d8f78568cdbe3ed62ad38fcc39f1d6d29777570753c5692"

  url "https://github.com/pppp606/meetlint/releases/download/v#{version}/Meetlint.dmg"
  name "Meetlint"
  desc "Brings Claude Code into engineering meetings"
  homepage "https://github.com/pppp606/meetlint"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Meetlint.app"

  zap trash: [
    "~/.claude/skills/meetlint-issues",
    "~/.claude/skills/meetlint-listen",
    "~/.claude/skills/meetlint-recap",
    "~/.local/share/meetlint",
    "~/Library/Preferences/io.github.pppp606.meetlint.plist",
  ]

  caveats <<~EOS
    If you turned on Meetlint's indicator in Claude Code's status line, turn it off in
    Meetlint → Settings before `brew uninstall --zap`: zap removes the script it runs.
  EOS
end

cask "meetlint" do
  version "0.1.0"
  sha256 "0ebdd047ed4f533a08b94bb546cd4fc43ea381e9678f51bfa58cba78cd15be99"

  url "https://github.com/pppp606/meetlint/releases/download/v#{version}/Meetlint.dmg"
  name "Meetlint"
  desc "Brings Claude Code into engineering meetings"
  homepage "https://github.com/pppp606/meetlint"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "Meetlint.app"

  zap trash: [
    "~/.claude/skills/meetlint-issues",
    "~/.claude/skills/meetlint-listen",
    "~/.claude/skills/meetlint-recap",
    "~/.local/share/meetlint",
    "~/Library/Preferences/io.github.pppp606.meetlint.plist",
  ]
end

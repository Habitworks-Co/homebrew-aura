cask "aura" do
  version "1.6.2"
  sha256 "47b306f3bedf079c89b9f88eaa593f16802457ddc8577ef72c841af1405d8f33"

  url "https://aura.habitworks.co/releases/Aura-#{version}.dmg"
  name "Aura"
  desc "Floating productivity panel for to-dos and notes"
  homepage "https://aura.habitworks.co/"

  livecheck do
    url "https://aura.habitworks.co/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Aura.app"

  zap trash: [
    "~/Library/Caches/com.habitworks.aura",
    "~/Library/HTTPStorages/com.habitworks.aura",
    "~/Library/Saved Application State/com.habitworks.aura.savedState",
  ]
end

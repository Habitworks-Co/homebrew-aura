cask "aura" do
  version "1.6.0"
  sha256 "d4398d5ec5ea28a0596b627c88f79fb484541a5d812aef9c83295a9096674061"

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

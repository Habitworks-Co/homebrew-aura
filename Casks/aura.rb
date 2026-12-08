cask "aura" do
  version "1.6.4"
  sha256 "ea2bc3ce4c4a349dee56b78daf0a2fd0a7748abb6ed8de8578011c760708d928"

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

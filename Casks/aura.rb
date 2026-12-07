cask "aura" do
  version "1.6.1"
  sha256 "d44c8f9b4a0ba1ea8567adcaca2226e13fd14c280437000af52f9e7642b8b9ef"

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

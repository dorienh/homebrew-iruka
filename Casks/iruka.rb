cask "iruka" do
  version "1.2.2.0"
  sha256 "f812edb3681d52b49cf15dbe8cd77e71e5165a4fa4b385de7dab1fa4410fed16"

  url "https://github.com/dorienh/iruka-releases/releases/download/v#{version}/Iruka-#{version}.dmg"
  name "Iruka"
  desc "File manager with an embedded terminal"
  homepage "https://iruka.sh/"

  livecheck do
    url "https://raw.githubusercontent.com/dorienh/iruka-releases/main/appcast.xml"
    strategy :sparkle
  end

  # Sparkle updates the app itself; without this brew would fight it.
  auto_updates true
  depends_on macos: :sonoma

  app "Iruka.app"
  # The `iruka` command (open a folder, reveal a file) ships inside the app.
  binary "#{appdir}/Iruka.app/Contents/Resources/iruka"

  zap trash: [
    "~/Library/Application Support/Iruka",
    "~/Library/Application Support/dorienherremans.com.Iruka",
    "~/Library/Caches/dorienherremans.com.Iruka",
    "~/Library/Containers/dorienherremans.com.Iruka.FinderSync",
    "~/Library/Preferences/dorienherremans.com.Iruka.plist",
  ]
end

cask "kc-uvtools" do
  version "6.2.0"
  sha256 arm:   "a12dbd3c61050080301600baef43a4ef7c7be944ed6e33c092834b4b8d08948f"

  url "https://github.com/sn4k3/UVtools/releases/download/v#{version}/UVtools_osx-arm64_v#{version}.zip"
  name "UVtools"
  desc "MSLA/DLP, file analysis, calibration, repair, conversion and manipulation"
  homepage "https://github.com/sn4k3/UVtools"

  auto_updates true
  depends_on macos: :ventura

  app "UVtools.app"

  postflight_steps do
    run "/usr/bin/xattr",
      args: ["-d", "-r", "com.apple.quarantine", "{{appdir}}/UVtools.app"],
      must_succeed: false,
      print_stderr: false
    
    run "/usr/bin/codesign",
        args: ["--force", "--deep", "--sign", "-", "{{appdir}}/UVtools.app"],
        base: :appdir
  end

  zap trash: [
    "~/Library/Preferences/com.UVtools.plist",
    "~/Library/Saved Application State/com.UVtools.savedState",
  ]
end
class Nowline < Formula
  desc "Parse, validate, and convert .nowline roadmap files"
  homepage "https://github.com/lolay/nowline"
  version "0.14.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lolay/nowline/releases/download/v0.14.0/nowline-macos-arm64"
      sha256 "3669b5098d12a8b20ba396404755dac417438d103a37ad1eaf0042941c52df9a"
    else
      url "https://github.com/lolay/nowline/releases/download/v0.14.0/nowline-macos-x64"
      sha256 "00871a687d8dbf5912f664a904c992a3e18bf3c5221bd61af2f369c734b36f24"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lolay/nowline/releases/download/v0.14.0/nowline-linux-arm64"
      sha256 "579ddb287e39efdadab367dd2a9dc260dbf2cca82e8acb27414d84f274d5ea15"
    else
      url "https://github.com/lolay/nowline/releases/download/v0.14.0/nowline-linux-x64"
      sha256 "67ef43bf99dfdc252fa0fbc13dd93817238df24a7220d5a01531c2f73d39e9b1"
    end
  end

  resource "manpage" do
    url "https://github.com/lolay/nowline/releases/download/v0.14.0/nowline.1"
    sha256 "815efd13539a71b5e9ef6cdec0b8453b80b85c686867c8b88040c0e8c82c6b40"
  end

  resource "manpage5" do
    url "https://github.com/lolay/nowline/releases/download/v0.14.0/nowline.5"
    sha256 "77a1471fe46b5d78ec23e4912db4f2a9f0c653060c5c0686966d0989280a9673"
  end

  resource "manpage-fr" do
    url "https://github.com/lolay/nowline/releases/download/v0.14.0/nowline.fr.1"
    sha256 "1d0f4e492d4c22053da30e7f59b300147c858b2b09db25b190500848563d61d0"
  end

  resource "manpage-fr-5" do
    url "https://github.com/lolay/nowline/releases/download/v0.14.0/nowline.fr.5"
    sha256 "20b742066f6996c5669b7da3d084a7d86296391fc1116cdeea0bc4fceed2ce59"
  end

  def install
    bin.install Dir["nowline-*"].first => "nowline"
    resource("manpage").stage { man1.install "nowline.1" }
    resource("manpage5").stage { man5.install "nowline.5" }
    resource("manpage-fr").stage { (share/"man/fr/man1").install "nowline.fr.1" => "nowline.1" }
    resource("manpage-fr-5").stage { (share/"man/fr/man5").install "nowline.fr.5" => "nowline.5" }
  end

  test do
    system "#{bin}/nowline", "--version"
  end
end

class Nowline < Formula
  desc "Parse, validate, and convert .nowline roadmap files"
  homepage "https://github.com/lolay/nowline"
  version "0.15.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lolay/nowline/releases/download/v0.15.0/nowline-macos-arm64"
      sha256 "912abda9335180b07125ed24084923ed17364f37bef32e55c1a25ee6ba8f4881"
    else
      url "https://github.com/lolay/nowline/releases/download/v0.15.0/nowline-macos-x64"
      sha256 "3e69f56e43ce0ef7baf28e960f15ccde194293e6e29d242840340ff583309a3e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lolay/nowline/releases/download/v0.15.0/nowline-linux-arm64"
      sha256 "5f83decce303ec0360718a774e1b55dd8368dace15d83cd6809ad055b0f9f131"
    else
      url "https://github.com/lolay/nowline/releases/download/v0.15.0/nowline-linux-x64"
      sha256 "bb05861c954b243278c0af0ce71733c0117f36fb4ce7e6852ad1d562ef097719"
    end
  end

  resource "manpage" do
    url "https://github.com/lolay/nowline/releases/download/v0.15.0/nowline.1"
    sha256 "f229a48481828440573925a31eb271716515c945908fd311c11a6de50792180a"
  end

  resource "manpage5" do
    url "https://github.com/lolay/nowline/releases/download/v0.15.0/nowline.5"
    sha256 "77a1471fe46b5d78ec23e4912db4f2a9f0c653060c5c0686966d0989280a9673"
  end

  resource "manpage-fr" do
    url "https://github.com/lolay/nowline/releases/download/v0.15.0/nowline.fr.1"
    sha256 "bbc81121eb37cd9d7d773e7438c1c893eb9a976c902716f86dae71df1c3e5021"
  end

  resource "manpage-fr-5" do
    url "https://github.com/lolay/nowline/releases/download/v0.15.0/nowline.fr.5"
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

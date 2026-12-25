class Nowline < Formula
  desc "Parse, validate, and convert .nowline roadmap files"
  homepage "https://github.com/lolay/nowline"
  version "0.17.1"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lolay/nowline/releases/download/v0.17.1/nowline-macos-arm64"
      sha256 "d3636b30d98d1311c49f13c3a536d488f57a2c7ac59fc867a4256de812119e38"
    else
      url "https://github.com/lolay/nowline/releases/download/v0.17.1/nowline-macos-x64"
      sha256 "e209fbd54b02ce19fb00102fae328f640e1be2e529d6c277d98613c9a241bba2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lolay/nowline/releases/download/v0.17.1/nowline-linux-arm64"
      sha256 "04c40401050289e9abe0912e040c80d8e0b8d5bb21441fd929cbe90692205fbb"
    else
      url "https://github.com/lolay/nowline/releases/download/v0.17.1/nowline-linux-x64"
      sha256 "448ea3f56508d581583a9d5457ed5dbb87ab72e984d46b7ea16d82a801a2d78a"
    end
  end

  resource "manpage" do
    url "https://github.com/lolay/nowline/releases/download/v0.17.1/nowline.1"
    sha256 "85f5f502a25cb151eb64a2ebd030bd03640bf53823d16533e67570160ee75bbe"
  end

  resource "manpage5" do
    url "https://github.com/lolay/nowline/releases/download/v0.17.1/nowline.5"
    sha256 "40ce659276ddc404cbb611c1c21721f776a01460767a25faae9418207a1b5d8a"
  end

  resource "manpage-fr" do
    url "https://github.com/lolay/nowline/releases/download/v0.17.1/nowline.fr.1"
    sha256 "e5fdfd27c475643fc3f0ab2b148b3db5109fa72d4111748ae88ef7d298b98223"
  end

  resource "manpage-fr-5" do
    url "https://github.com/lolay/nowline/releases/download/v0.17.1/nowline.fr.5"
    sha256 "8a865bdd8f8233060d79cebc6b26bb1390b3655b61bb9eb53e672a42900024d5"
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

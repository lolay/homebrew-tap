class Nowline < Formula
  desc "Parse, validate, and convert .nowline roadmap files"
  homepage "https://github.com/lolay/nowline"
  version "0.17.3"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lolay/nowline/releases/download/v0.17.3/nowline-macos-arm64"
      sha256 "f59ba2f2e9c3394d77fc869d03b22fb0a34443290914bd3e3076ca6699af3142"
    else
      url "https://github.com/lolay/nowline/releases/download/v0.17.3/nowline-macos-x64"
      sha256 "5fa5cb9e962cbda54739775542747067e830b306d55681ab6d1b37ca1dfb70ba"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lolay/nowline/releases/download/v0.17.3/nowline-linux-arm64"
      sha256 "fc8211896c648eab9be40fdb07bdd30edffd26934cfcf3cfb3621357f5b10294"
    else
      url "https://github.com/lolay/nowline/releases/download/v0.17.3/nowline-linux-x64"
      sha256 "ddbfb1143791aa59ad9d7ad084f9ddbdb7f48ce7f609ac5158da482bcae38096"
    end
  end

  resource "manpage" do
    url "https://github.com/lolay/nowline/releases/download/v0.17.3/nowline.1"
    sha256 "85f5f502a25cb151eb64a2ebd030bd03640bf53823d16533e67570160ee75bbe"
  end

  resource "manpage5" do
    url "https://github.com/lolay/nowline/releases/download/v0.17.3/nowline.5"
    sha256 "40ce659276ddc404cbb611c1c21721f776a01460767a25faae9418207a1b5d8a"
  end

  resource "manpage-fr" do
    url "https://github.com/lolay/nowline/releases/download/v0.17.3/nowline.fr.1"
    sha256 "e5fdfd27c475643fc3f0ab2b148b3db5109fa72d4111748ae88ef7d298b98223"
  end

  resource "manpage-fr-5" do
    url "https://github.com/lolay/nowline/releases/download/v0.17.3/nowline.fr.5"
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

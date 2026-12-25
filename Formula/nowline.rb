class Nowline < Formula
  desc "Parse, validate, and convert .nowline roadmap files"
  homepage "https://github.com/lolay/nowline"
  version "0.17.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lolay/nowline/releases/download/v0.17.0/nowline-macos-arm64"
      sha256 "06106d8569398ed53c1ca41e3d4ccacbaf83c108adffe85d1c23e4b45b8e365a"
    else
      url "https://github.com/lolay/nowline/releases/download/v0.17.0/nowline-macos-x64"
      sha256 "7e1490284ff57177016b268f62c1c9cce64e957b51d197c6cfcf29aa488c1b3b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lolay/nowline/releases/download/v0.17.0/nowline-linux-arm64"
      sha256 "f1bbc0eb56ea65ac00870808040b5ba53768912f8b2b0ba2375849d829f278ec"
    else
      url "https://github.com/lolay/nowline/releases/download/v0.17.0/nowline-linux-x64"
      sha256 "d3e13c46d4b006256771efa989a81873f037d23b4167f1bc4aef9836fb19247a"
    end
  end

  resource "manpage" do
    url "https://github.com/lolay/nowline/releases/download/v0.17.0/nowline.1"
    sha256 "85f5f502a25cb151eb64a2ebd030bd03640bf53823d16533e67570160ee75bbe"
  end

  resource "manpage5" do
    url "https://github.com/lolay/nowline/releases/download/v0.17.0/nowline.5"
    sha256 "40ce659276ddc404cbb611c1c21721f776a01460767a25faae9418207a1b5d8a"
  end

  resource "manpage-fr" do
    url "https://github.com/lolay/nowline/releases/download/v0.17.0/nowline.fr.1"
    sha256 "e5fdfd27c475643fc3f0ab2b148b3db5109fa72d4111748ae88ef7d298b98223"
  end

  resource "manpage-fr-5" do
    url "https://github.com/lolay/nowline/releases/download/v0.17.0/nowline.fr.5"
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

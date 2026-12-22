class Nowline < Formula
  desc "Parse, validate, and convert .nowline roadmap files"
  homepage "https://github.com/lolay/nowline"
  version "0.16.4"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lolay/nowline/releases/download/v0.16.4/nowline-macos-arm64"
      sha256 "61624ee41392751d6f575957bf067561430c6017f2efbbfb8f77abcceb6579fe"
    else
      url "https://github.com/lolay/nowline/releases/download/v0.16.4/nowline-macos-x64"
      sha256 "730ae0da8a79dc14fbdeccd85912a60757d645ed57e08cec4929d46f0adee84b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lolay/nowline/releases/download/v0.16.4/nowline-linux-arm64"
      sha256 "b5e9868027527f6363bcdee61f13e43cc2a8259d02ddd9149e231a348de86f28"
    else
      url "https://github.com/lolay/nowline/releases/download/v0.16.4/nowline-linux-x64"
      sha256 "e99135b5a7a410eb7e5a489b5c9d40b643e1604ae45c64970409a321194f529a"
    end
  end

  resource "manpage" do
    url "https://github.com/lolay/nowline/releases/download/v0.16.4/nowline.1"
    sha256 "85f5f502a25cb151eb64a2ebd030bd03640bf53823d16533e67570160ee75bbe"
  end

  resource "manpage5" do
    url "https://github.com/lolay/nowline/releases/download/v0.16.4/nowline.5"
    sha256 "40ce659276ddc404cbb611c1c21721f776a01460767a25faae9418207a1b5d8a"
  end

  resource "manpage-fr" do
    url "https://github.com/lolay/nowline/releases/download/v0.16.4/nowline.fr.1"
    sha256 "e5fdfd27c475643fc3f0ab2b148b3db5109fa72d4111748ae88ef7d298b98223"
  end

  resource "manpage-fr-5" do
    url "https://github.com/lolay/nowline/releases/download/v0.16.4/nowline.fr.5"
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

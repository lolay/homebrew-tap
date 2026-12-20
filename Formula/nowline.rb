class Nowline < Formula
  desc "Parse, validate, and convert .nowline roadmap files"
  homepage "https://github.com/lolay/nowline"
  version "0.16.3"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lolay/nowline/releases/download/v0.16.3/nowline-macos-arm64"
      sha256 "123b8d8e3f204d18ffc93eb3cdd1eb48d42a2b041f80f8001452b10b2807e1a7"
    else
      url "https://github.com/lolay/nowline/releases/download/v0.16.3/nowline-macos-x64"
      sha256 "80f360239d20aab7e6a75f643d81dfdf9bbf0cd60c5fe3548e7c9db6cddbf70a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lolay/nowline/releases/download/v0.16.3/nowline-linux-arm64"
      sha256 "4397e2ac7f959594304d9ccf656e712a8b72e75f7788f29998d4d6270d9bd3a2"
    else
      url "https://github.com/lolay/nowline/releases/download/v0.16.3/nowline-linux-x64"
      sha256 "c0eddb7e5154732ec998a81bd8f6a560c22c8d0fee43aa65fbb85da3c8abd182"
    end
  end

  resource "manpage" do
    url "https://github.com/lolay/nowline/releases/download/v0.16.3/nowline.1"
    sha256 "85f5f502a25cb151eb64a2ebd030bd03640bf53823d16533e67570160ee75bbe"
  end

  resource "manpage5" do
    url "https://github.com/lolay/nowline/releases/download/v0.16.3/nowline.5"
    sha256 "40ce659276ddc404cbb611c1c21721f776a01460767a25faae9418207a1b5d8a"
  end

  resource "manpage-fr" do
    url "https://github.com/lolay/nowline/releases/download/v0.16.3/nowline.fr.1"
    sha256 "e5fdfd27c475643fc3f0ab2b148b3db5109fa72d4111748ae88ef7d298b98223"
  end

  resource "manpage-fr-5" do
    url "https://github.com/lolay/nowline/releases/download/v0.16.3/nowline.fr.5"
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

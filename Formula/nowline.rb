class Nowline < Formula
  desc "Parse, validate, and convert .nowline roadmap files"
  homepage "https://github.com/lolay/nowline"
  version "0.17.2"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lolay/nowline/releases/download/v0.17.2/nowline-macos-arm64"
      sha256 "c57fb352be4689627f5269e87054f12c2288e057b178892650f9fd074f3c663a"
    else
      url "https://github.com/lolay/nowline/releases/download/v0.17.2/nowline-macos-x64"
      sha256 "8a6426a42e49f5808eddf9e616f31193964e4b9f9edb37b7c9f9a17c37a07a23"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lolay/nowline/releases/download/v0.17.2/nowline-linux-arm64"
      sha256 "289c7bd81c293da3de3917fa5c6493124d2310cbd4f497d41d33947eaab7bb5c"
    else
      url "https://github.com/lolay/nowline/releases/download/v0.17.2/nowline-linux-x64"
      sha256 "d39c1ee75c416eeb56569584d5448d15f9c802796434f74c004d48abaae5e7ea"
    end
  end

  resource "manpage" do
    url "https://github.com/lolay/nowline/releases/download/v0.17.2/nowline.1"
    sha256 "85f5f502a25cb151eb64a2ebd030bd03640bf53823d16533e67570160ee75bbe"
  end

  resource "manpage5" do
    url "https://github.com/lolay/nowline/releases/download/v0.17.2/nowline.5"
    sha256 "40ce659276ddc404cbb611c1c21721f776a01460767a25faae9418207a1b5d8a"
  end

  resource "manpage-fr" do
    url "https://github.com/lolay/nowline/releases/download/v0.17.2/nowline.fr.1"
    sha256 "e5fdfd27c475643fc3f0ab2b148b3db5109fa72d4111748ae88ef7d298b98223"
  end

  resource "manpage-fr-5" do
    url "https://github.com/lolay/nowline/releases/download/v0.17.2/nowline.fr.5"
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

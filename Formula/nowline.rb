class Nowline < Formula
  desc "Parse, validate, and convert .nowline roadmap files"
  homepage "https://github.com/lolay/nowline"
  version "0.16.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lolay/nowline/releases/download/v0.16.0/nowline-macos-arm64"
      sha256 "946a288f9487aab02118ca23e0afe998df83c142b8e8053647944a5f5f6b4e2f"
    else
      url "https://github.com/lolay/nowline/releases/download/v0.16.0/nowline-macos-x64"
      sha256 "70651f4ecfd335aafbf54cf1ddd62105bcf9cd410034b8d693b140995e0df156"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lolay/nowline/releases/download/v0.16.0/nowline-linux-arm64"
      sha256 "15bfe12c1d7e9da3d562aef55280e803ba17ad13b91a488bb0027f2ba4f7142f"
    else
      url "https://github.com/lolay/nowline/releases/download/v0.16.0/nowline-linux-x64"
      sha256 "4e23e26592d516065b8de4c5cae9b880b4b61515d7cfcd3c8187ff4c1883b0b4"
    end
  end

  resource "manpage" do
    url "https://github.com/lolay/nowline/releases/download/v0.16.0/nowline.1"
    sha256 "011cda9832283671127d418aaaaf9aadff408a29b445ab1be275df60df7c9486"
  end

  resource "manpage5" do
    url "https://github.com/lolay/nowline/releases/download/v0.16.0/nowline.5"
    sha256 "ed4042596c27492e54c0c19b8a7cf379701e2453d83bb69c06e02127991345dc"
  end

  resource "manpage-fr" do
    url "https://github.com/lolay/nowline/releases/download/v0.16.0/nowline.fr.1"
    sha256 "7b506bfe0c5485960ea1a0569dfe897bf6946032436b162afbd473b068ee57b1"
  end

  resource "manpage-fr-5" do
    url "https://github.com/lolay/nowline/releases/download/v0.16.0/nowline.fr.5"
    sha256 "82eca95b0542657179142e2e6054e1c61b068d4d6399af1b95531fbd79554401"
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

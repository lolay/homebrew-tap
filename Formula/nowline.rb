class Nowline < Formula
  desc "Parse, validate, and convert .nowline roadmap files"
  homepage "https://github.com/lolay/nowline"
  version "0.16.1"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lolay/nowline/releases/download/v0.16.1/nowline-macos-arm64"
      sha256 "8b92d7ff3282e02ee7d1706a1455b649bdce503c025a96c0d69d4af1d5bac44d"
    else
      url "https://github.com/lolay/nowline/releases/download/v0.16.1/nowline-macos-x64"
      sha256 "0c5fc66b67020ddeb964320698003e66e5288a3a67a28686d46c3387e8c4369a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lolay/nowline/releases/download/v0.16.1/nowline-linux-arm64"
      sha256 "767d67d6956d5678e8d9cf9159d98d195ba545768ecf4d8db50b00bacc934fb2"
    else
      url "https://github.com/lolay/nowline/releases/download/v0.16.1/nowline-linux-x64"
      sha256 "e98084710c71a0c3b8743f3a5530bc35f21bfbbd48e382d7c65acace937a4754"
    end
  end

  resource "manpage" do
    url "https://github.com/lolay/nowline/releases/download/v0.16.1/nowline.1"
    sha256 "011cda9832283671127d418aaaaf9aadff408a29b445ab1be275df60df7c9486"
  end

  resource "manpage5" do
    url "https://github.com/lolay/nowline/releases/download/v0.16.1/nowline.5"
    sha256 "ed4042596c27492e54c0c19b8a7cf379701e2453d83bb69c06e02127991345dc"
  end

  resource "manpage-fr" do
    url "https://github.com/lolay/nowline/releases/download/v0.16.1/nowline.fr.1"
    sha256 "7b506bfe0c5485960ea1a0569dfe897bf6946032436b162afbd473b068ee57b1"
  end

  resource "manpage-fr-5" do
    url "https://github.com/lolay/nowline/releases/download/v0.16.1/nowline.fr.5"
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

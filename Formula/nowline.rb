class Nowline < Formula
  desc "Parse, validate, and convert .nowline roadmap files"
  homepage "https://github.com/lolay/nowline"
  version "0.16.2"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lolay/nowline/releases/download/v0.16.2/nowline-macos-arm64"
      sha256 "8062dc005fc6448b6c4741c764736a5572b5bae97fdb07a47f647b793eab07a4"
    else
      url "https://github.com/lolay/nowline/releases/download/v0.16.2/nowline-macos-x64"
      sha256 "ad3b6e5bfe9f279aa2bd060437043d4d96127b9a973a00d1f6750b33508ea91e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lolay/nowline/releases/download/v0.16.2/nowline-linux-arm64"
      sha256 "3903b88faa4189a5259e4b5676e2ee13376b942066006831bf71554a9c76c946"
    else
      url "https://github.com/lolay/nowline/releases/download/v0.16.2/nowline-linux-x64"
      sha256 "9a7dd9b1f32adcd2cfd203e61159127103f46d8b4ba1f476e76a5f22b531af1b"
    end
  end

  resource "manpage" do
    url "https://github.com/lolay/nowline/releases/download/v0.16.2/nowline.1"
    sha256 "3de8b63b14b488ff0cbfb6ee340508434398a3374dbe85682dc1153f6a7a796c"
  end

  resource "manpage5" do
    url "https://github.com/lolay/nowline/releases/download/v0.16.2/nowline.5"
    sha256 "ed4042596c27492e54c0c19b8a7cf379701e2453d83bb69c06e02127991345dc"
  end

  resource "manpage-fr" do
    url "https://github.com/lolay/nowline/releases/download/v0.16.2/nowline.fr.1"
    sha256 "a5ead629247af832daf12b3426a33fe60791b60a8ca5da19dca462c32cc035c1"
  end

  resource "manpage-fr-5" do
    url "https://github.com/lolay/nowline/releases/download/v0.16.2/nowline.fr.5"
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

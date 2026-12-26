class Passbroker < Formula
  desc "Lend your logins to an agent session, on your approval"
  homepage "https://github.com/lolay/passbroker"
  version "0.1.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lolay/passbroker/releases/download/v0.1.0/passbroker_0.1.0_darwin_arm64.tar.gz"
      sha256 "c1e61396386fe551d5de936e52d361d836e78040eb811db60295bb6c4f9dd786"
    else
      url "https://github.com/lolay/passbroker/releases/download/v0.1.0/passbroker_0.1.0_darwin_amd64.tar.gz"
      sha256 "64166a8518ba85d1761027199be886bb16b382aeafb328532f8e785d7d71efee"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lolay/passbroker/releases/download/v0.1.0/passbroker_0.1.0_linux_arm64.tar.gz"
      sha256 "dc7971bd2d78bfab740afd40b1e96db2fb58ad7ebfce1c124058ac68379d5008"
    else
      url "https://github.com/lolay/passbroker/releases/download/v0.1.0/passbroker_0.1.0_linux_amd64.tar.gz"
      sha256 "2e8bc5fd997ea3a6d88a02fb3573de56f416e2f1a75bee063001bda48397d440"
    end
  end

  def install
    bin.install "passbroker"
    # Every locale's pages: man/man1, and man/<locale>/man1 as they're added.
    man.install Dir["man/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/passbroker --version")
    assert_path_exists man1/"passbroker.1"
  end
end

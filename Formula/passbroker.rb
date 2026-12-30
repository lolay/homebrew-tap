class Passbroker < Formula
  desc "Lend your logins to an agent session, on your approval"
  homepage "https://github.com/lolay/passbroker"
  version "0.2.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lolay/passbroker/releases/download/v0.2.0/passbroker_0.2.0_darwin_arm64.tar.gz"
      sha256 "b72e43f4b6643e6b114aa92566fde90e2415fa166b59215692fb2fa687d68ed4"
    else
      url "https://github.com/lolay/passbroker/releases/download/v0.2.0/passbroker_0.2.0_darwin_amd64.tar.gz"
      sha256 "620caa8ddf679a1f509d8a8a8bb1223ebdf7eeaaac178d72709eb1863a65c20d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lolay/passbroker/releases/download/v0.2.0/passbroker_0.2.0_linux_arm64.tar.gz"
      sha256 "8de84f0e668db31d3978806ace1e86268f4ba580aed4fcdf9f5e1103ed83db78"
    else
      url "https://github.com/lolay/passbroker/releases/download/v0.2.0/passbroker_0.2.0_linux_amd64.tar.gz"
      sha256 "a45798b99d1c770579f6a6797f34d5cd533595449056917fda9b5235fe4d4ee6"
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

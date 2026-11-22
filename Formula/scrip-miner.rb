class ScripMiner < Formula
  desc "CPU miner for the Scrip proof-of-work token"
  homepage "https://scrip.credit"
  version "0.0.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ohmictech/scrip/releases/download/v0.0.2/scrip-miner-macos-arm64.tar.gz"
      sha256 "ec6e1ec797867545a4973b689feda5effec17d067ec65c53d66546ba401c98be"
    end

    on_intel do
      url "https://github.com/ohmictech/scrip/releases/download/v0.0.2/scrip-miner-macos-x86_64.tar.gz"
      sha256 "b4b2e5ffa543be420ea4dbeac5876cc57e961c83739a60f42b92536266863147"
    end
  end

  on_linux do
    url "https://github.com/ohmictech/scrip/releases/download/v0.0.2/scrip-miner-linux-x86_64.tar.gz"
    sha256 "5ce85aba5f4486e80c04a8e5b03f6619c061fadfb73fdb2d6f00dc62cbf50668"
  end

  def install
    bin.install "scrip-miner"
  end

  def caveats
    <<~EOS
      First run writes config.toml and wallet.json into the current directory and
      prints an address. Fund that address with a little ETH for gas, then run
      `scrip-miner` again and it starts mining. The contract address is already
      pre-filled.

      wallet.json holds a private key in plaintext. Keep the balance low.
    EOS
  end

  test do
    assert_match "scrip-miner", shell_output("#{bin}/scrip-miner --help")
  end
end

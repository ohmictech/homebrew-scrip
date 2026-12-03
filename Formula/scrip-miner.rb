class ScripMiner < Formula
  desc "Miner for the Scrip proof-of-work token"
  homepage "https://scrip.credit"
  version "0.0.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ohmictech/scrip/releases/download/v0.0.3/scrip-miner-macos-arm64.tar.gz"
      sha256 "1eec8bb0d3ca6d7e06edc55d1543a10c488a95c986f66048b3558b2f564c99c3"
    end

    on_intel do
      url "https://github.com/ohmictech/scrip/releases/download/v0.0.3/scrip-miner-macos-x86_64.tar.gz"
      sha256 "ac7c69e75901419edc5de8ab4f4f61e6d74d8ab004f0a3d6cdea6031604b9bf0"
    end
  end

  on_linux do
    url "https://github.com/ohmictech/scrip/releases/download/v0.0.3/scrip-miner-linux-x86_64.tar.gz"
    sha256 "795c007f5ab90b64d2e7779b9687a8d5f181cbdb32b306a928585979d7c6d00f"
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

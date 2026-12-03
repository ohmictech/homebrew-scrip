class ScripMiner < Formula
  desc "Miner for the Scrip proof-of-work token"
  homepage "https://scrip.credit"
  version "0.0.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ohmictech/scrip/releases/download/v0.0.4/scrip-miner-macos-arm64.tar.gz"
      sha256 "4ef70aac0dd2814308731c8883b728f3d4d6a631e6b3d2d990d01d9da07d08b7"
    end

    on_intel do
      url "https://github.com/ohmictech/scrip/releases/download/v0.0.4/scrip-miner-macos-x86_64.tar.gz"
      sha256 "f274a7dae5c733b965d4700517e4427e4fb1e91fb6bcda526e7cd73199c72a64"
    end
  end

  on_linux do
    url "https://github.com/ohmictech/scrip/releases/download/v0.0.4/scrip-miner-linux-x86_64.tar.gz"
    sha256 "39f0b3c8de66e1ff7b08b796ea9d95801e309cc1cbac6c8eac0d65a0496f5d3b"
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

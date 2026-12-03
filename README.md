# Scrip miner, for Homebrew

```sh
brew install ohmictech/scrip/scrip-miner
```

That installs the prebuilt release binary for macOS (Apple silicon or Intel) or
Linux x86_64. No Rust toolchain required.

Then, in whatever directory you want to mine from:

```sh
scrip-miner
```

First run writes `config.toml` and `wallet.json` there and prints an address.
Fund that address with a little ETH for gas, run it again, and it mines. The
contract address is pre-filled, so there is nothing to edit.

Uninstall with `brew uninstall scrip-miner`.

- Source: https://github.com/ohmictech/scrip
- Site: https://scrip.credit
- Contract: `0x3DD0bD1c597916b7D89A172a0ba9ff82bC1aFFe2`

`wallet.json` holds a private key in plaintext. Keep the balance low.

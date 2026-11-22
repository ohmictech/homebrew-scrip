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
- Contract: `0x50F15a52d251Dfa33862eEe0b5BbB80f5283e9E9`

`wallet.json` holds a private key in plaintext. Keep the balance low.

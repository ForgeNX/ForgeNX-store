<p align="center">
  <a href="https://forgenx.io"><img src=".github/forgenx-banner.jpg" alt="ForgeNX: built for miners. The ForgeNX Engine and nine solo-mining node apps." width="100%"></a>
</p>

<h1 align="center">ForgeNX App Store</h1>

<p align="center"><b>The official apps for ForgeNX: the ForgeNX Engine and a solo-mining node app for each coin.</b></p>

<p align="center">
  <a href="https://forgenx.io">Website</a> ·
  <a href="https://github.com/ForgeNX/forgenx/releases/latest">Download ForgeNX</a> ·
  <a href="https://forgenx.io/support/">Support</a> ·
  <a href="https://www.facebook.com/groups/forgenx">Community</a>
</p>

This repository is the ForgeNX App Store. Every ForgeNX machine reads it to list, install and update its apps. **You don't need to download anything from here:** open **App Store** on your ForgeNX desktop and install apps from there.

New to ForgeNX? It's an operating system for solo mining on your own hardware. See [forgenx.io](https://forgenx.io) or the [ForgeNX download page](https://github.com/ForgeNX/forgenx).

---

## The apps

| | App | What it is | Node software | Runs on |
|---|---|---|---|---|
| <img src="forgenx-engine/icon.png" width="40"> | **ForgeNX Engine** | Your pools and miners: Stratum V1 and V2, Nexus Mesh, Fleet Balance, What to Mine | | PC, Pi |
| <img src="forgebtc/icon.png" width="40"> | **ForgeBTC** | Bitcoin full node + solo mining pool | Bitcoin Core | PC, Pi |
| <img src="forgebch/icon.png" width="40"> | **ForgeBCH** | Bitcoin Cash full node + solo mining pool | Bitcoin Cash Node | PC, Pi |
| <img src="forgexec/icon.png" width="40"> | **ForgeXEC** | eCash full node + solo mining pool | Bitcoin ABC | PC, Pi |
| <img src="forgedgb/icon.png" width="40"> | **ForgeDGB** | DigiByte full node + solo mining pool | DigiByte Core | PC, Pi |
| <img src="forgefb/icon.png" width="40"> | **ForgeFB** | Fractal Bitcoin full node + solo mining pool; can be merge-mined | Fractal Bitcoin node | PC |
| <img src="forgebsv/icon.png" width="40"> | **ForgeBSV** | Bitcoin SV pruned node + solo mining pool | SV Node | PC |
| <img src="forgebc2/icon.png" width="40"> | **ForgeBC2** | Bitcoin II full node + solo mining pool | BitcoinII Core | PC |
| <img src="forgebch2/icon.png" width="40"> | **ForgeBCH2** | Bitcoin Cash II full node + solo mining pool | Bitcoin Cash II Core | PC, Pi |
| <img src="forgeppc/icon.png" width="40"> | **ForgePPC** | Peercoin full node + solo mining pool | Peercoin Core | PC, Pi |
| <img src="forgenmc/icon.png" width="40"> | **ForgeNMC** | Namecoin full node, merge-mined through the Engine | Namecoin Core | PC, Pi |

"Pi" means a Raspberry Pi 4 or 5 running ForgeNX (beta). ForgeFB, ForgeBC2 and ForgeBSV aren't on the Pi yet, because their nodes aren't published for ARM; ForgeNX tells you so if you try.

## How to use them

1. **Install the ForgeNX Engine first.** Every coin app connects to it, so it needs to be installed and running before any coin app.
2. **Install a coin app** from the App Store, and enter your payout address. ForgeNX checks the address as you type it.
3. **Point your miners at the pool.** The Engine and each coin app show the pool addresses for Stratum V1 and V2, ready to copy. Or point them at the Nexus Mesh, one address for all your nodes.
4. **Wait for the node to sync.** The app shows its progress and the time left. Your miners can start as soon as it's ready.

Blocks your miners find are paid straight to your payout address. ForgeNX takes a 1% development fee from each block found, paid in the same block; merge-mined blocks carry no fee. You can add a donation of your own, to any address, in each app's settings.

Each coin app keeps a pruned copy of its blockchain by default to save disk space (on coins that support it), and you can switch pruning off. Each app stands alone: install, stop or remove one without touching the others.

## Updates

ForgeNX checks this store for new versions and tells you when an update is ready. Install it from the App Store with one click. An app you've stopped stays stopped after an update.

## Signed and checked

Every app here is signed with ForgeNX's release key, key ID `19fb30aec9ab8cee`. Before it installs or updates an app, your ForgeNX checks the signature, and refuses an app that isn't signed or has been changed since. Each app's ForgeNX images are pinned by their exact digest in the signed files, so what's installed is exactly what was signed.

The signatures for ForgeNX's own releases are kept here too, and checked the same way when ForgeNX installs or updates itself. The public key is on [forgenx.io/download](https://forgenx.io/download/#check).

## What's in this repository

```
forgenx-engine/            the ForgeNX Engine
forgebtc/, forgebch/, …    one folder per coin app
  umbrel-app.yml           the app's name, version, description and links
  docker-compose.yml       its containers
  icon.png                 its icon
  forgenx.sig              ForgeNX's signature on the two files above
.signatures/forgenx-os/    signatures for ForgeNX releases
umbrel-app-store.yml       the store's name
```

The apps' container images are published on the [GitHub Container Registry](https://github.com/orgs/ForgeNX/packages), for 64-bit Intel and AMD PCs and for ARM (Raspberry Pi), except where the table says otherwise.

## Other app stores

ForgeNX can also use community and custom app stores, added from its App Store. Apps from those stores are made by others, under their own terms, and you install them at your own risk.

## Help

- **Something not working?** See [forgenx.io/support](https://forgenx.io/support/), or [contact us](https://forgenx.io/support/#contact).
- **Community:** the [ForgeNX Facebook group](https://www.facebook.com/groups/forgenx)

## Terms and licences

The ForgeNX Engine, the ForgeNX coin apps and the files in this repository are ForgeNX's, used under the [ForgeNX terms of service](https://forgenx.io/terms/): you may install and use them for your own mining, but not copy, modify, resell or rebrand them. The node software inside each coin app (Bitcoin Core, Bitcoin Cash Node, Bitcoin ABC, DigiByte Core, the Fractal Bitcoin node, BitcoinII Core, Bitcoin Cash II Core, Peercoin Core and Namecoin Core) belongs to its own project and stays under its own open-source licence.

The ForgeNX Engine is built using [GoStratumEngine](https://get.gostratumengine.io/), developed by MMFP Solutions LLC, and used under a licence agreement with them.

"ForgeNX", "Forge Nexus" and the ForgeNX logo are trademarks of ForgeNX.

---

<p align="center">© 2026 ForgeNX · <a href="https://forgenx.io">forgenx.io</a></p>

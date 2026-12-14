# Piggy’s Matcha Town

[Watch the gameplay trailer · 28s · 4.5 MB](https://raw.githubusercontent.com/gxglxhx2/piggy-matcha-town/main/media/town.mp4) · Piano soundtrack · Morning at Strawberry Post

![Tea shop](media/shop.jpg)

<details>
<summary>Explore 11 more screenshots</summary>

![garden](media/garden.jpg)

![mill](media/mill.jpg)

![home](media/home.jpg)

![villa](media/villa.jpg)

![map](media/map.jpg)

![stock](media/stock.jpg)

![catalog](media/catalog.jpg)

![stickers](media/stickers.jpg)

![checkout](media/checkout.jpg)

![receipt](media/receipt.jpg)

![studio](media/studio.jpg)

</details>


[简体中文](README.md) · [Download for Mac](https://github.com/gxglxhx2/piggy-matcha-town/releases/latest)

Version 3.2.0 adds a greeting card studio to a watercolor-style 3D shopkeeping game.

## Install

Download `PiggyMatchaTown-3.2.0-mac-universal.dmg` from Releases and drag the app into Applications. Requires macOS 12 or later. Includes Apple silicon and Intel binaries. The game works offline; sending email requires an internet connection.

This build is ad-hoc signed and has not been notarized with Apple. On first launch, macOS may require confirmation in System Settings → Privacy & Security.

## Greeting studio

Open Settings → Greetings, the shop journal, or the greeting button shown after checkout.

- Sixteen occasions include everyday wishes, Christmas, New Year, Valentine’s Day, Easter, Halloween, Thanksgiving, Mother’s Day, Father’s Day, birthdays, Lunar New Year, Lantern Festival, Dragon Boat Festival, Qixi, Mid-Autumn Festival, and China’s National Day.
- Choose Chinese, English, or bilingual card text. Add a recipient, personal message, and signature.
- Arrange 60 package stickers and 60 unpacked product stickers. Drag, resize, rotate, reorder, undo, and redo.
- Drafts are saved on the current device. Export a 1800 × 1200 PNG, save a PDF, or use the native print dialog. Exports exclude editing outlines and email settings.
- Send PNG attachments directly through Resend. Each user must configure their own Resend API key and verified sender address in Email setup. The key is stored in macOS Keychain and can be removed from the same settings dialog.

Never commit email credentials to GitHub. Email service limits, pricing, and sender verification depend on the account you configure. An accepted API request does not guarantee delivery. No live delivery test has been performed because no email service credentials have been supplied.

## Game

Run a tea shop with 60 products, six 3D shelving units, six warehouse zones, scanning and checkout, a tea garden, a six-stage tea workshop, home decoration, and original synthesized music. Automatic, 1080p, 2K, and 4K rendering options are available. Most game controls are in Chinese; greeting content supports English.

## Build

On a Mac with Xcode Command Line Tools installed, run the following commands.

```bash
bash scripts/build-mac.sh
bash scripts/make-dmg.sh
```

Builds appear in `dist/`. `Game/` contains the game and embedded assets. `Mac/` provides the WKWebView host, native export and printing, Keychain storage, and email integration. `scripts/` contains the packaging scripts.

No personal saves, email keys, or Apple signing certificates are included. Transfer game progress between the browser and Mac app through JSON save export and import. Export a backup before upgrading or switching devices.

## Rights

Three.js is distributed under the MIT License; see `Game/Three-License.txt`. No overall open-source license has been selected for the game or artwork. Public visibility does not grant unrestricted permission to reuse, modify, or redistribute them.

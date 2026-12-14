# 德胜门小猪 · 抹茶小镇 / Piggy’s Matcha Town

[观看实机短片 · 28 秒 · 4.5 MB](https://raw.githubusercontent.com/gxglxhx2/piggy-matcha-town/main/media/town.mp4) · 钢琴配乐《草莓邮局的清晨》

![抹茶商店](media/shop.jpg)

<details>
<summary>展开查看另外 11 张游戏实景</summary>

![茶园](media/garden.jpg)

![石磨工坊](media/mill.jpg)

![家园](media/home.jpg)

![别墅](media/villa.jpg)

![地图](media/map.jpg)

![仓库](media/stock.jpg)

![商品](media/catalog.jpg)

![贴纸](media/stickers.jpg)

![收银](media/checkout.jpg)

![小票](media/receipt.jpg)

![贺卡](media/studio.jpg)

</details>


[English](README.en.md) · [Mac 下载 / Download](https://github.com/gxglxhx2/piggy-matcha-town/releases/latest)

3.2.0 节日贺卡版。一款水彩贴纸风格的 3D 休闲经营游戏，附带可以自由拼贴的节日贺卡工作台。

## 安装

从 Releases 下载 `PiggyMatchaTown-3.2.0-mac-universal.dmg`，打开后将“抹茶小镇”拖入 Applications。支持 macOS 12 或更新版本、Apple 芯片和 Intel Mac。游戏资源全部内置，可以离线游玩，只有发送邮件需要联网。

下载包使用临时签名，尚未经过 Apple Developer ID 签名与公证。首次打开可能需要在“系统设置 → 隐私与安全性”中确认。

## 节日贺卡

在“设置 → 节日贺卡”或“手账 → 设计节日贺卡”进入工作台，结账后的小票页也有入口。

- 16 种模板涵盖日常、圣诞、元旦、情人节、复活节、万圣节、感恩节、母亲节、父亲节、生日、春节、元宵、端午、七夕、中秋、国庆。
- 可以选择中文、英文或双语，填写收件人、祝福和署名。
- 使用原游戏的 60 张包装贴纸及 60 张拆封实物贴纸，自由拖放、缩放、旋转、调整前后层次，支持撤销和重做。
- 草稿自动保存在当前设备。PNG 导出为 1800 × 1200 像素，PDF 可供分享和打印。导出不会包含编辑选框、邮箱或配置。
- 邮件发送使用 Resend，发送 PNG 贺卡附件。首次使用需在“邮件配置”中填写个人的 Resend API Key 和服务已验证的发件地址。密钥保存在 macOS 钥匙串，可在同一配置窗口清除。

请勿把 API Key 写入源码或提交到 GitHub。每位使用者自行配置邮件服务。服务限制、费用和发件域名验证按个人邮件服务账户为准。界面中的“已提交发送”表示邮件服务已接受请求，不保证最终送达。当前发布未配置真实邮件服务，因此尚未进行真实收件测试。

## 经营内容

60 款商品、六组立体货架、六区仓库、扫码收银、茶园、六步制茶、房屋和家具布置，以及原创程序音乐。支持自动、1080P、2K 和 4K 画质。

## 从源码构建

在 Mac 安装 Xcode Command Line Tools 后执行以下命令。

```bash
bash scripts/build-mac.sh
bash scripts/make-dmg.sh
```

安装包输出至 `dist/`。Mac 原生窗口使用 WKWebView 加载本地游戏。`Game/` 为游戏和素材，`Mac/` 为窗口、导出、打印、钥匙串和邮件集成，`scripts/` 为打包脚本。

本仓库不包含个人存档、邮件密钥或 Apple 签名证书。网页版与 Mac 版之间可以导出和导入 JSON 存档。更换设备或升级前建议先导出备份。

## 授权

Three.js 使用 MIT License，详见 `Game/Three-License.txt`。游戏整体和美术尚未选择开源许可证。公开可见不表示授予任意使用、修改或再分发权限。

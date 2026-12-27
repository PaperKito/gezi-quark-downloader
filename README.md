# 鸽子下载（GeZi）· fork

基于官方 [huaotem-bot/GeZi-downloader](https://github.com/huaotem-bot/GeZi-downloader) **v2.5.0** 的独立 fork，完整功能（八网盘、免转存、高并发、边下边播等）以官方为准，这里只写我们加的东西。

## 我们加了什么、有什么用

**二维码解析 UA 池（通用版）**

有些资源站的分享二维码里放的并不是网盘链接，而是自家的一次性中转短链（按 UA 分流，桌面端只显示「请用手机扫描打开」，手机扫却能正常跳到网盘）。原来扫出来是一串看不懂的地址，解析不了。

现在扫出这类普通链接时会多一个「查找」按钮：点了之后用 4 个 UA（Android / iPhone / 微信 / 桌面）轮换跟跳，从跳转页或页面代码里把真实的网盘分享链接还原出来，自动填进链接框并解析。

- **不写死任何网盘**：跟跳和抠链接是通用的，是不是可支持的分享链接交给上游解析器判定，所以夸克 / UC / 阿里 / 迅雷 / 移动 139 / 115 / 天翼 / PikPak 全都能用，官方以后新增网盘也不用改这里。
- **不默认联网**：要不要查由你点，确认框可勾「此后不再提示」。

## 下载

从 [Releases](https://github.com/PaperKito/gezi-quark-downloader/releases) 下载 `GeZi-v2.5.0-win-x64.zip`，解压后双击 `GeZi-download.exe` 即可。仅支持 Windows 10/11 x64（.NET Framework 4.8）。

软件内「检查更新」指向本 fork 的 Releases，有新版会提示。

## 源码构建

```bash
dotnet build GeZi.slnx -c Release
```

许可证 AGPL-3.0，见 [LICENSE](LICENSE)；第三方组件见 [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md)。

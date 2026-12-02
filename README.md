# 杀可梦 · Shakémon · シャケモン

《影之刃零》Steam Windows 版的单机回合制对战 Mod。用杀气印在处决时收服敌人，把最多六只伙伴编入队伍，轮换上场挑战 NPC 和原版首领。界面跟随游戏的中文、英文或日文设置。

> 到此为止了，就这些了，太麻烦了，不弄了，应该不会有更新了。

**[在 Nexus Mods 下载 v0.205 玩家版](https://www.nexusmods.com/phantombladezero/mods/1742?tab=files)** · [三语更新说明](release/RELEASE-NOTES.md)

完整安装与游玩指南 · [简体中文](PLAYER-GUIDE.md#简体中文) · [English](PLAYER-GUIDE.md#english) · [日本語](PLAYER-GUIDE.md#日本語)

## 安装

1. 退出游戏，在 Steam 的「管理 → 浏览本地文件」打开安装目录。先备份整个 `ProjectPBZ/Saved/SaveGames/Steam/<账号ID>/`。升级时，把旧的 `Shakemeng` 文件夹也移到游戏目录外备份。
2. 安装本作适配的 UE4SS，加载器与 `platform/steam/PBZ.exe` 同级。Steam 构建 `26936481` 还需安装指南中列出的两个定位文件。[UE4SS 本作适配包](https://github.com/KintaroModding/ue4ss/releases/tag/v4.0.0) · [定位文件与安装步骤](PLAYER-GUIDE.md#安装与升级)
3. 解压 `Shakemeng-v0.205.zip`，把里面的 `Shakemeng` 文件夹放入 `platform/steam/ue4ss/Mods/`。确认 `Mods/Shakemeng/Scripts/main.lua` 在位，再启动游戏。

## 从第一只伙伴开始

- **收服**　首次读档看到提示时，按 **1** 或手柄 **A／×** 领取杀气印。普通怪或精英出现原版处决提示时发动处决，落印完成后即可收服。图鉴变体分别收录，再次处决同一变体会播放原版动作。
- **编队**　在「角色 → 装备」找到饰品下方的六个「杀可梦」出战格，点一个格子，再选已收服伙伴的图鉴头像。到铃铛存档即可保留队伍，怪物资料可在「读物 → 图鉴」查看。
- **挑战首领**　支持的首领战会自动打开首发选择。每回合可以出招、换宠、用魂背包里的药或撤退。回合战与原版首领共用血条，满足原版条件就播放转阶段演出。撤退后可用魂接着打，首领保留剩余生命。
- **挑战 NPC**　与 NPC 交谈时，若出现挑战提示，按 **H** 或长按手柄左摇杆 **L3** 即可开战。在当前存档首次击败这位 NPC 时，魂可获得意识尘埃，金额随章节提高。

项目原创代码、工具、测试和文档采用 MIT 许可证。杀气印模型、贴图和处决动作为项目方提供的美术素材，游戏模型、立绘和音效从玩家安装的游戏中读取，各类美术与游戏内容的权利归各自权利人。[许可证](LICENSE) · [开发说明](DEVELOPMENT.md)

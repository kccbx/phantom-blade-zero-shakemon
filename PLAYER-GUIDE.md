# 杀可梦 · Shakémon · シャケモン

## 简体中文

### 安装与升级

首次安装 UE4SS 时，将适用于本游戏的加载器放在实际运行的 `platform/steam/PBZ.exe` 旁。先启动游戏一次，确认 `platform/steam/ue4ss/UE4SS.log` 已生成，再装杀可梦。v0.189 预览包此前实测的游戏构建为 26367565，加载器为 v4.0.0 PreRelease（3b4aec5a）。首次安装可在适配包页面找到 `phantombladezero_ue4ss_v4.0.0.zip` 与对应配置。 [影之刃零加载器适配包](https://github.com/KintaroModding/ue4ss/releases/tag/v4.0.0) · [UE4SS 下载](https://github.com/UE4SS-RE/RE-UE4SS/releases) · [安装文档](https://docs.ue4ss.com/installation-guide.html)

**Steam 构建 26936481**　退出游戏，备份 `platform/steam/ue4ss/UE4SS_Signatures/`，再把上游的 `GNatives.lua` 和 `GUObjectArray.lua` 放到这个目录。旧配置可能只识别两个旧构建。使用原加载器 3b4aec5a 和这两个文件，开发版已通过读档和第二章 NPC 对战验证。 [已实测的上游配置](https://github.com/UE4SS-RE/RE-UE4SS/tree/ef15eba8864a6f0d03c218a320bb8c595e2d4ed6/assets/CustomGameConfigs/Phantom%20Blade%20Zero/UE4SS_Signatures)

退出游戏。在 Steam 库中打开《影之刃零》的「管理 → 浏览本地文件」，先备份 `ProjectPBZ/Saved/SaveGames/Steam/<你的账号ID>/` 整个目录。升级时，把旧的 `Shakemeng` 文件夹也移到备份目录。解压玩家安装包 `Shakemeng-v0.205.zip`，将里面的 `Shakemeng` 放到游戏的 `platform/steam/ue4ss/Mods/`。打开 `Mods/Shakemeng/Scripts/` 应能看到 `main.lua`。重启后在 `UE4SS.log` 搜索 `Duel prototype v0.205 registered` 可确认加载成功。

如果标题按钮显示 `{ButtonText}`，而且装有旧版自由地图传送插件，请先退出游戏，把 `ProjectPBZ/Content/Paks/~mods/` 里的 `zFreeMapTeleport_999_P.pak`、同名 `.ucas` 和 `.utoc` 一起移到游戏外备份。小号仅移开这三个文件，就恢复了读档和第二章对战。

### 收服、编队与对战

读档后按 **1** 或 **A／×** 领取杀气印。普通怪或精英出现原版处决提示时，按提示键（默认键盘 **E**、手柄 **B／○**）。落印动作完成后即可收服该变体。已经收服的变体再次被处决时会播放原版动作。本档首次收服时会显示「我收服杀可梦了！」，按 **1**、**A／×** 或单击鼠标关闭提示。

在「角色 → 装备」饰品下方选一个出战格，按 **A／×** 打开选人页。再按 **A／×** 编入高亮伙伴，或按 **Esc** 或 **B／○** 取消并回到原格。已在队伍中的伙伴会和当前格交换位置。到铃铛存档，可保留收藏与编队。怪物资料见「读物 → 图鉴」。队伍为空时会提示先收服伙伴，确认后继续原版战斗。遇到支持的 Boss 时，选择首发，再选战斗、换宠、道具或撤退。键盘按界面数字选择，手柄用方向键移动、**A／×** 确认。选择指令后，屏幕下方的战报随行动自动推进。重要结果会多停留片刻，无需逐条按确认。单独面对首领时，普通回合从选择指令、双方出招到读完战报并返回菜单，原版战场全程保持暂停。援军实际参战、双方已进入抓投、剧情触发或状态效果需要结算时，对应的原版演出和结算才会继续。换宠消耗一回合。撤退会保留当前 Boss 生命。序章 Boss 不可收服，首次马车追命保持原版战斗。如需停用，退出游戏，把整个 `Shakemeng` 文件夹移到 `Mods` 以外。如需回退，把当前模组和存档各备份一份，再恢复同一时间点的旧模组和存档。进度会回到备份时刻。

在招式、换宠或道具页按 **B／○** 会回到对战主菜单，并选中刚才的指令。在首发页或主菜单按 **B／○** 会打开撤退确认。再按一次 **B／○** 即可取消撤退，继续选人或下指令。

助战沿用原版触发条件。例如，满足条件后，弦者幻象会在白赤练战中现身，由原版 AI 自行行动。你仍然只给当前出战的杀可梦下指令，弦者也不占六个出战格。

刚读档时，如果六格标题显示「正在读取」或「暂未读到队伍，正在重试」，可以停在装备页。伙伴数据就绪后，原队伍的图标会自动出现，再选择要更换的格子。

对战菜单支持鼠标。左键点击一行执行指令，右键返回上一层。队伍六格全满时也能右键返回。主菜单右键会打开撤退确认。

本地开发版的「道具」会列出魂已获得的全部药瓶。超过五种即可翻页。选一瓶会用掉当前对战的一次用量，并把药效给当前出战的杀可梦。 每次新开战时，药瓶次数按这瓶药的原版上限补满。BOSS 转阶段沿用本场余量，撤退后重新挑战则重新计次。即使魂在原版已经用完这瓶药，伙伴在新对战中仍可使用。伙伴沿用魂已装备的饰品，例如珍玩妖织提升生命上限、筋力绑带提升伤害、香薰药盒提升药瓶治疗量。换宠后，新上场的伙伴也能获得这些加成。魂装备静心小葫芦时，伙伴破防后即使满血也能喝药，立即回满杀气。魂身上已生效的多周目饰品攻击、减伤和杀气上限加成也会传给伙伴。

即使出战伙伴满血，也可以从「道具」选择青蛇药剂来解冻、清除冰冻积累或清除麻痹积累。每次使用消耗一份本场药量；能节省药量的饰品仍按自身规则生效。

阿花使用「后撤聚拢花」时，六片花瓣从外围向目标施放时的位置收拢。擦到花瓣会掉血，花心随后爆发。即使刀击落空或阿花换下场，花阵仍会继续。受影响一方的状态栏会显示离爆发还有几秒。

本地开发版中，魂装备神奇刀鞘并切换主武器时，出战伙伴在接下来 2 秒内受到的攻击伤害降低 25%。强化后为 3 秒内降低 40%。期间挨普通攻击时，伙伴仍会扣血，但会站稳在原位。换宠会继承剩余时间。

魂佩戴「妙手连环」「妙手在握」「妙手千钧」时，分别提高已适配的双持、单手、双手武器招式伤害。已实测双斧暴徒的劈击和投斧、黄袍暴徒的棍击、阿花的鬼头刀斩击。普通加成 10%，精炼加成 18%。

魂装备开光玉佩后，场上的伙伴喝药还会随机触发回春、吐火、毒雾或混沌火球。精炼后也可能自爆。吐火和毒雾会伤到使用者。毒雾的持续伤害会给目标留下最后 1 点生命。

魂装备混沌狂戒时，在场伙伴按混沌灼烧实际削去的杀气回复自身杀气。普通戒指回复 50%，「改」回复 75%，「极」回复 100%。回复量折算为这只伙伴的杀气格，零头会累计。

魂装备「碧血云天」时，伙伴在一秒内命中三次，接下来两秒的物理和属性伤害提高 15%。「改」提高 25%，「极」提高 35%。普通档冷却五秒，两个强化档冷却四秒。飞贼、双镐疯妇、乌鸦和青影魅的已适配连招逐次结算。青影魅先近斩四次，再放两枚飞刃。打在尖刺盾上时，只有前四斩会反伤。触发首领转阶段时会收招。 蛊鹤的毒子弹命中后，已造成伤害的中毒跳伤也计入碧血云天的连击。佩戴普通碧血云天时，九连发中的第三发就可能获得增伤。 换宠后，持续毒伤的有效命中仍归施毒者。目标降到 1 点生命后，后续毒跳不会刷新连击或绝望护符的计时。

魂装备「凝血符」时，六只伙伴被带出血的招式命中后，流血概率和大出血积累均降低 50%，强化后降低 80%。青影魅的两枚飞刃分别判定。流血可以叠加，每层持续三秒。大出血积满时，目标会立即损失生命。「雪与血」还能在对手流血时提高伙伴的物理和属性伤害。如果流血的对手正在出招，它受到的流血伤害也会提高。

杀气头巾能让持续生效的药品多回 15% 杀气，强化后为 30%。六个出战格都读取魂当前佩戴的饰品。疯医用「远程戳吸血2」或「地牢困阵」击中对手时，回复自身最大生命的 4%。

魂装备「活木符」时，青影魅的飞刃也能让歌女人偶和黄金刺杀偶流血。普通符可积累基准值的 50%，强化后为 70%。火犬仍然免疫。剑偶「玉璧」的原版血伤抗性可以挡住大出血造成的伤害。

魂装备聚宝盆时，伙伴打赢 NPC 的首胜意识尘埃增加 10%，精炼后增加 20%。每名 NPC 在同一存档只发一次首胜奖励。退出游戏前，传送到另一处驿铃，让游戏保存钱包和首胜记录。

魂装备反击护腕并触发完美格挡后，伙伴在剩余时限内命中可增伤 20%，精炼后为 30%。普通护腕持续 2 秒，精炼后持续 3 秒。连招按每次命中的时间计算。

峨眉刺伙伴消耗杀气或受到削气后，等待 2 秒开始自然回气，每秒恢复杀气条的 1 格（满值 10 格）。魂装备普通或精炼胭脂盒时，等待缩短至 1 秒或 0.2 秒。再次耗气或受削气会重新计时。红衣女剑客与峨眉刺的回气速度相同。魔渊的龙柱二号变体等待 1 秒，每秒恢复 2 格。白山剑护法、冰剑峨眉和黄袍暴徒均不会自然回气。

我方伙伴、NPC 的伙伴和原版首领共用一套规则。每段以出招变体的原版攻击力 × 2.5 和招式倍率计算。零耗气攻击的直接伤害取六成。对无盾目标比较完整一招的伤害时，如果纯伤害技花了杀气却只打出普攻或更低的伤害，就提高这招的直接伤害。有控制效果、削气更强或能主动举盾的招式另算。蓝衣长枪暴徒对同种时，双方满血 500、无额外加减伤，普攻每次 180，三次击倒。零耗气的「三连2」每次 150，四次击倒。「推开再刺」花 2 格打 225，「后撤戳1」花 3 格打 245。对手剩 220 血时，普攻会留给它 40 血反击，先用「推开再刺」就能直接击倒。铁狂花 4 格杀气，两段强招全中能击倒一只满血 500 的无盾小怪。举盾仍能减轻正面物理伤害。

同一变体的伙伴在装备相同时，无论挑战 NPC 还是原版首领，最大生命都相同。基础生命较低的伙伴照样用自己的血量应战。原版首领或助战打中伙伴时，招式伤害除以当前阶段的首领生命倍率，再从伙伴血条扣除。转阶段时，伙伴以剩余生命继续战斗，原版共用血条的敌人仍共用同一血池。

自 v0.205-rc9 起，我方或 NPC 训练家的伙伴用普攻命中时可回复 2 格杀气，每次普攻最多回复一次，回满即止，破防恢复期间只按原有节奏回气。

破防后，峨眉剑阵、红衣女剑客和龙柱二号需要 19 秒回满杀气，斗笠、冰剑与 NPC 版峨眉剑需要 21.5 秒。魂装备普通或精炼沉香念珠可分别缩短 15% 或 30%。

持盾伙伴可以在「战斗」里选择「举盾防御」。它会先架起盾牌，挡住这一回合来自正面的物理攻击。近战打在荆棘暴徒的尖刺盾上，出手的一方也会扣血。羽弓客和火弓客可以选「普通射击」从远处攻击，箭打在盾上会减伤，射手不会被盾刺扎伤。荆野和马匪作为伙伴出战时，可以把背上的盾拿到左手防御。下一回合改用其他指令，盾会收回背上。

本地开发版中，伙伴与 NPC 派出的杀可梦各自有盾耐久。盾破后，本场换下再登场也无法继续举盾。击碎尖刺盾的最后一击免受反伤。魂装备破盾符时，伙伴直接命中盾牌造成的耐久损失增加 50%，精炼后增加 100%。对荆野时，削减的是他原版的盾耐久，撤退回即时战斗后仍保留。

黄金刺杀偶的前冲踢腿同时造成物理和雷属性伤害。魂装备元素增伤或雷抗饰品时，前者提高伙伴打出的雷伤，后者减少伙伴受到的雷伤。

首领战中，雷击会向命中的原版首领累积引雷。魂装备月雷华灯时，实际放电还能波及首领附近的敌人。小雪战的助战也会受到雷击，共用血条会随之下降。

在 NPC 对战里，双方上场的杀可梦受到雷击后都会显示引雷积累。积累越高，越容易触发落雷。换下伙伴后积累继续衰减，替补不会代它承受落雷。

前两章已实测的 33 个伙伴变体被敌人削空杀气时，杀气会逐步恢复。主动花光杀气不会触发破防恢复。恢复期间可以换宠或使用付得起的招式，敌人再次命中仍可扣血。冰封人屠使用右闪跳扑时，中段挨打会保留 1% 杀气；起跳前和收招后都可以被破防。冰封人屠还可以释放毒雾，持续 15 秒，20 秒后可再次施放。雾中更难削气，破防会使雾消散。对手须在 2.5 米内才会中毒，伤害受对方毒抗影响。魂佩戴沉香念珠可缩短伙伴的破防时间。大盾暴徒、荆棘暴徒、刀盾暴徒和山贼高手在盾牌完整时仍可受伤，普通攻击的削气要等盾碎后才生效。

蛊鹤的「毒子弹」连射九枚，每枚命中时按伙伴攻击力的一半计算中毒积累，再应用首领的毒抗。触发原版转阶段或终结时，剩余弹数会取消。追命转阶段后，第二阶段有自己的异常状态。吞噬尸体的小雪免疫中毒，弹丸的物理部分仍可削减她的共用血条。

毒加特林朝目标脚下引爆，两米内的余毒每 0.2 秒结算一次。离开可避开余毒，返回后再次受伤。蛊鹤换下场后毒地仍会生效，原版 BOSS 转阶段时清除。两块毒地重叠时，由先落地的那块造成伤害；它消退后，另一块接着生效。技能冷却期间可免费使用毒子弹。对战界面显示中毒阶数。场下伙伴不承受中毒伤害，毒效持续时间仍会流逝。少数连续命中的升阶时点与原版仍有差异。

狂犬、乌鸦和“机灵鬼”不会因杀气耗尽进入破防，也不会触发破防回血。领取新装备时，先关闭原版获得说明，再向 NPC 发起挑战。

活金人拳、刀、棍开场带有金身护体。武器命中会先削减护体耐久，魂装备破盾符可加快破碎。护体完整时可以用雷造成额外伤害，火和中毒积累无效。金身破碎会同时扣血并清空杀气，原来的衣料重新显现。本场换下再上场会保留破碎状态。

魂装备舞扇后，已校验的伙伴招式按照原版实机记录的每段移动距离增加伤害。判定生成时取值，同一招的前后两击可以获得不同加成。普通舞扇最多提高 40%，精炼后最多提高 60%。近距离连击和远距离飞扑的收益不同。

正气凌然使伙伴特殊连招的杀气消耗减少 15%，精炼后减少 30%。原本消耗 2 点的招式分别消耗 1.7 或 1.4 点。招式菜单和伙伴血条下方都会显示实际数值，多段连招只扣一次。

魂装备残破容器时，伙伴用消耗杀气的特殊连招打中敌人，整招伤害提高 15%，精炼后提高 25%。若药效免去此次消耗，这一招伤害照常。独孤绝印提高特殊连招对敌人的杀气削减，普通为 8%，精炼为 15%，免耗气时也有效。普通攻击、举盾和单独的投技沿用各自的规则。

魂戴着万杀巧锁完成处决后，伙伴在原效果的剩余时间里也能享受增伤。普通每层 +5%，最多两层。精炼每层 +10%，最多三层。换宠沿用剩余时间。防冰符使直接冰伤与冻结时间各减少 50%，精炼后各减少 80%。冰冻积累较高时，上场的杀可梦会持续损失生命，最低保留 1 点。换到后排可以避开持续伤害。冰击还会短暂拖慢出招，积累越高，动作恢复得越晚。杀可梦被冻结时仍可换宠或用药。换宠期间冻结时间照常经过，换上的伙伴保留自己的状态。灭法冰棱使伙伴的冰冻积累提高 30%，精炼后提高 50%。青影魅的实测冻结时间在三档下均约 5 秒。

在这版本地候选包中，寒冰乐师偶的「技能 05」与奇术系的「红枪」「蓝眼冰球」「右跑冰锥」可向首领累积冰冻。正面架盾能挡下这些招式的冰冻积累。首领冻结时跳过出招，助战仍可各自行动。大瀑布追命的两个阶段及铁狂均可被冻结。小雪冻结时，仍能行动的助战会继续攻击当前伙伴。

首领的血条旁会显示冰冻积累、冻结和抗性。敌方助战的招式跨过换宠菜单时，恢复行动后仍可命中。用空的不尽水在尖刺盾反伤击败助战后会返还一次，本场就能再喝。原版背包中的药量独立保留。

多名敌人围攻时，谁从正面近战打中伙伴的尖刺盾，谁承受反伤。魂佩戴的对骑乘敌人增伤饰品也会按撞盾者当时的骑乘状态生效。

选择回合指令时，已经开口的 Boss 或助战角色会把这句台词说完。字幕沿用游戏里的开关。开启字幕时，回合提示会为正在显示的文字让出位置。

收服持斧彭猛后，在「战斗」的招式页选择「彭猛斧投」。消耗一半杀气上限，抓住后连续三击。若对手在第一或第二击已倒下，剩余攻击会取消。

第一章的彭猛和阿花各有抓投相关台词。能否听到取决于原版抓投的结果。彭猛的两种投技和阿花的抓投命中时，镜头会切到原版特写。大瀑布追命的钩镰和铁狂的摔投命中时也会切换镜头。出战伙伴跟随魂的受击动作，演出结束后回到回合菜单。魂保留原有生命。

第八章回访冬林时，花千笑抓住出战伙伴后会在原版特写中劝酒，荆野的吸血抓投也有专属台词。开启原版字幕后，可在回合提示下方看到说话人的名字和台词。

荆野离开坐骑时，回合菜单会收起。等下马或坠马动作结束，菜单会自动回来，双方接着用当时的剩余生命对战。
骑乘中的荆野生命降到六成以下时，可能刚开始下马就转为坠马。如果坠马打断了下马台词的触发时点，这次就听不到那句台词。

对战彭猛时，伙伴招式也会削减他的原版杀气。若在他倒下前打出失衡，可以听到他的第一句破势台词。同一场等他恢复，再打出一次失衡，他会说另一句。若追出了开战区域，最后一击会让魂和彭猛回到本场开战位置完成原版处决。

第一章红房子战后，领完三件奖励，再到铃铛存档或传送到另一处铃铛。退出游戏前完成这一步，读档时清道夫和剧情物品都会保留。

玩家在 RC8、RC9 用实体手柄验证了这些操作。与老乞丐交谈时长按 **L3** 开战，用 **A** 确认首发或装备伙伴，用 **B** 从选人页返回原装备格、从招式页返回本回合菜单。

与可挑战的 NPC 对话时按 **H** 或长按手柄左摇杆 **L3** 发起挑战。在第一章驿站与炼邪交谈，看到她的台词和挑战提示时就按挑战键。进入「武器升级／离开」选项后，提示会消失。首次打赢该 NPC，魂会获得意识尘埃。第一章 **50～450**，第二章 **600～1,000**，后续按章节继续增加。每个 NPC 单独计数，读回已保存的胜利后再战也不会重复给钱。

**已知问题**　部分环境曾出现 GPU 超时或退出游戏时的访问冲突（0xC0000005）。这两种现象在启用和移除模组时都有记录，原因尚未确定。

若当前伙伴在 BOSS 转阶段的同一击倒下，转场后可选择存活的替补。全队倒下时，转场结束直接由魂继续原版战斗。

## English

### Installation and upgrades

For a first-time UE4SS setup, install a compatible loader beside `platform/steam/PBZ.exe`, start the game once, and check for `platform/steam/ue4ss/UE4SS.log` before adding Shakémon. The PBZ package includes the game-specific configuration. [PBZ loader package](https://github.com/KintaroModding/ue4ss/releases/tag/v4.0.0) · [UE4SS downloads](https://github.com/UE4SS-RE/RE-UE4SS/releases) · [Installation guide](https://docs.ue4ss.com/installation-guide.html)

**Steam build 26936481.** With the game closed, back up `platform/steam/ue4ss/UE4SS_Signatures/` and copy the upstream `GNatives.lua` and `GUObjectArray.lua` into that directory. The development version loaded a save and completed a Chapter 2 NPC duel test with loader 3b4aec5a and these files. [Tested upstream configuration](https://github.com/UE4SS-RE/RE-UE4SS/tree/ef15eba8864a6f0d03c218a320bb8c595e2d4ed6/assets/CustomGameConfigs/Phantom%20Blade%20Zero/UE4SS_Signatures)

**Install.** Close the game. In Steam, use the game's Manage → Browse local files command to find the installation folder. Make a dated backup of the entire `ProjectPBZ/Saved/SaveGames/Steam/<your account ID>/` folder. When upgrading, move the previous Shakemeng folder outside Mods and keep it with the backup.

Extract the main download, `Shakemeng-v0.205.zip`. Copy its `Shakemeng` folder into `platform/steam/ue4ss/Mods/`. Check for `Mods/Shakemeng/enabled.txt` and `Mods/Shakemeng/Scripts/main.lua`. Launch the game. The UE4SS.log beside Mods should contain `Duel prototype v0.205 registered`. Choose English, Japanese or Chinese in the game's text settings. The mod follows that setting.

If the title menu shows `{ButtonText}` and you have the older Free Map Teleport add-on, close the game and move its three `zFreeMapTeleport_999_P` files (.pak, .ucas and .utoc) from `ProjectPBZ/Content/Paks/~mods/` into a backup outside the game. This resolved the title-menu issue on the test account.

### Catch, equip and battle

In battle, left-click a command row to select it. Right-click to go back, including when all six party slots are occupied. Right-clicking the main battle menu opens the retreat confirmation.

**Catch and equip.** Load a save, accept the Killing Intent Seal with **1** or **A/×**, then follow the execution prompt on an eligible enemy or elite. The default execution button is **E** on keyboard or **B/○** on controller. Finish the seal animation to catch that variant. Later executions on the same variant play normally. The first catch on a save displays “I caught a Shakémon!” Dismiss the notice with **1**, **A/×**, or a mouse click. At Character → Equip, choose one of the six slots beneath Accessories, then choose a portrait. On a controller, press **A/×** to open the slot and **A/×** again to select the highlighted companion. Press **Esc** or **B/○** to cancel and return to the same slot. Selecting a companion already on the team swaps its position. Keep at least one companion equipped. Open the base game's codex to browse entries. Use a bell to save your progress.

If the party heading shows “Loading” or “Retrying party load” just after loading a save, leave the equipment page open. Your party portraits will appear when the save data is ready.

**Fight.** If your party is empty, dismiss the message to continue in real time. Supported boss encounters open the lead selection automatically. Use the numbered commands or navigate with the controller and confirm with **A/×**. Once you choose a command, the messages at the bottom of the screen advance automatically as each action plays out. Important results stay on screen longer so you can read them. You do not need to press confirm after each action. In an ordinary round against a lone boss, the game world stays paused from command selection through both attacks and their battle messages, until the command menu returns. Reinforcements in the fight, a grab already in progress, a story sequence or an active status effect can still take the time they need to play out. A basic attack costs no Killing Intent. Stronger moves show their costs. Switching companions takes a turn. Select Retreat and confirm to resume real-time combat at the boss's current health. Native phase transitions, conditional allies and dialogue follow the encounter. The first carriage encounter plays in real time. Prologue bosses cannot be recruited.

Press **B/○** in the move, switch, or item menu to return to the battle menu with the previous command highlighted. From lead selection or the main battle menu, **B/○** opens the retreat prompt. Press **B/○** again to cancel.

Allies join when you meet the conditions for their appearance in the original encounter. The game’s AI controls them. They use none of your six party slots, and your commands still go to your active Shakémon.

In the local development build, the Items menu lists every medicine Soul owns. More than five medicines opens additional pages. Using one spends a battle charge and applies its effect to the active Shakémon. Each new battle starts with the medicine’s full charge count, even if Soul has used it up. Remaining charges carry over when a boss changes phase. Retreating and challenging again starts a new battle. Soul’s equipped accessories can raise a companion’s maximum HP, damage, or healing from medicine. These bonuses also apply when you switch companions. With the guard-break medicine charm equipped, a companion with a broken guard can drink at full HP to refill its Killing Intent. Active New Game Plus accessory bonuses to damage, damage reduction, and maximum Killing Intent also carry over.

When Hua uses Retreating Bloom, six petals spiral toward the spot where her target stood. A petal can graze a fighter before the center bursts. The field persists if the opening slash misses or Hua switches out. Check the affected side’s status bar for the time until the burst.

In the local development build, switching Soul’s main weapon with 神奇刀鞘 equipped reduces incoming attack damage for the active Shakémon by 25% for 2 seconds. The upgraded sheath reduces it by 40% for 3 seconds. The companion still takes damage from ordinary hits and holds its ground. A replacement companion inherits the remaining time.

Soul’s equipped weapon-damage charms now apply to the corresponding companion strikes. Verified examples include the twin-axe thug’s axe strikes and throw, the yellow-robed thug’s club strikes, and the bride’s cleaver slashes. The shield counter, kick and bride’s grab keep their usual damage in these tests. The bonuses are 10% before refinement and 18% after.

When Soul equips the jade drink charm, a companion that drinks can also trigger Rejuvenation, Fire Breath, Poison Mist or Chaos Fireball. Refined charms can trigger Self-Destruct. Fire Breath and Poison Mist can hurt the drinker. Poison damage over time leaves the target with at least 1 HP.

When Soul equips the Chaos Ring, the active Shakémon recovers 50% of the Killing Intent drained by its Chaos Burn. The first and second upgrades raise recovery to 75% and 100%, respectively. Recovery uses the bearer’s gauge scale and carries fractional gains forward.

When Soul equips the Congeal talisman, each of his six companions has a 50% lower chance to bleed from a hit, and each hit adds 50% less to its Bleed Gauge. Refinement raises both reductions to 80%. The cyan shadow’s two flying blades roll separately. Each Bleeding effect lasts three seconds and can stack. Filling the gauge deals immediate damage. With Snow and Blood equipped, a bleeding opponent increases the companion’s physical and elemental damage. The opponent also takes extra bleeding damage while attacking.

The headband that improves Killing Intent recovery increases the amount restored by ongoing medicine effects by 15%, or 30% when refined. All six party slots use the accessories Soul wears. The Mad Doctor restores 4% of his own maximum HP when his life-draining thrust or dungeon trap hits.

With the Livingwood Talisman equipped, flying blades can make both the singing puppet and the golden assassin puppet bleed. The standard talisman builds 50% of the usual Bleed Gauge on these targets. Refining it raises this to 70%. Flame hounds remain immune.

With Crimson Resolve equipped on Soul, landing three hits within one second gives the active Shakémon a two-second bonus to physical and elemental damage. The bonus is 15%, 25% or 35% by upgrade level. The cooldown is five seconds at base level and four seconds after upgrading. The supported combo attacks resolve one hit at a time. The cyan shadow strikes four times in melee and releases two blades. Hitting a spiked shield causes recoil damage on the four melee strikes. The combo ends when a boss changes phase. Poison damage between shots counts toward Crimson Resolve. With the unrefined accessory, the third shot of a nine-shot volley can already receive the damage bonus. Poison hits still count for their original caster after a switch. Once the target reaches 1 HP, poison stops refreshing the combo and charged-hit timers.

Soul’s treasure basin accessory increases the Remnant Dust from a first NPC victory by 10%, or 20% when refined. Each NPC awards this bonus once per save. Before quitting, travel to another bell to save both your Dust and your first victory.

When Soul wears the counter bracer and lands a perfect guard, companion hits deal 20% more damage for the rest of its two-second effect. Refinement raises the bonus to 30% for three seconds. Each hit of a combo uses its own impact time.

After an Emei dagger companion spends Qi or takes Qi damage, it waits two seconds, then recovers one point per second on the ten-point gauge. Soul’s rouge box shortens the wait to one second, or 0.2 seconds when refined. Each new loss restarts the wait. The red-robed swordswoman recovers at the same rate as the Emei dagger fighter. Moyuan’s second dragon-pillar form recovers two points per second after a one-second delay. The bamboo-hatted and ice-sword Emei fighters and the yellow-robed thug have no natural Qi recovery.

Your companions, NPC teams and bosses use the same damage rules. Each hit starts with the attacking variant’s original Attack × 2.5 and the move’s multiplier. Attacks that normally cost no Killing Intent deal 60% of their direct HP damage. Against an unguarded target, compare a full move with the basic attack. A paid damage-only move that previously hit for the same amount or less now deals extra direct damage. Stuns, stronger guard breaks and defensive moves retain their own effects. When two blue-clad spear-wielding thugs start at 500 HP without a guard or damage modifiers, a basic attack deals 180 and defeats the opponent in three hits. The free skill deals 150 and takes four hits. Shove and Thrust costs 2 Killing Intent and deals 225 damage. Retreating Thrust I costs 3 and deals 245. If you move first against a foe at 220 HP, a basic attack leaves it at 40 HP to strike back. Shove and Thrust finishes the fight. Both hits of Stone Hand Iron Fever’s 4-point move can defeat a full-health, unguarded 500 HP foe in one turn. A raised shield still reduces frontal physical damage.

A companion’s maximum HP depends on its variant and equipment and stays the same in NPC duels and boss encounters. A companion with low base HP keeps its smaller health pool. When a boss or reinforcement hits your companion, the damage is divided by the boss’s HP multiplier for that phase. Your companions carry their remaining HP into the next phase. Enemies that share a health bar in the base game still draw from the same pool.

Since v0.205-rc9, a basic attack that lands restores 2 Qi to your companion or an NPC trainer’s companion, once per attack and up to the gauge maximum, except during stance-break recovery when Qi refills at its usual rate.

After a stance break, the Emei sword formation fighter, the red-robed swordswoman and the second dragon-pillar form refill their Qi in 19 seconds. The bamboo-hatted, ice-sword and NPC Emei sword variants take 21.5 seconds. Soul’s Agarwood Prayer Beads shorten these times by 15%, or 30% when refined.

Choose **Raise Shield** in the Fight menu to guard against frontal physical attacks for the turn. A melee strike against the Thorned Thug’s raised shield also costs the attacker HP. Bow Shot lets either bowman fire from a distance. The shield reduces the physical damage from the arrow, and the archer stays beyond the spikes. As companions, Jing Ye and the mounted bandit draw the shield from their back into their left hand to guard. It returns to their back when they take another action.

In the local development build, each companion and each NPC trainer’s Shakémon has its own shield durability. A broken shield stays broken for the rest of the battle, including after a switch. The hit that shatters a spiked shield deals no recoil. Equipping Soul’s shield-breaking charm increases a companion’s direct shield damage by 50%, or 100% when refined. Against Jing Ye, hits wear down his original shield and the remaining durability carries over if you retreat.

If Soul wears the charm that raises damage after an execution, companions inherit its active stacks for the time left on the original effect. Each stack grants 5% more damage, up to two stacks. Refinement raises this to 10% per stack, up to three. Switching companions keeps the same timer. The ice resistance charm reduces direct ice damage by 50%, or 80% when refined.

The golden assassin puppet’s lunging kick deals both physical and lightning damage. Soul’s elemental charm increases the lightning portion dealt by companions. Soul’s lightning resistance charm reduces the lightning portion they receive.

Lightning hits can build charge on the original boss. With the Moon Lamp (月雷华灯) equipped on Soul, a discharge can also strike nearby enemies. In the Xiaoxue fight, it can hit her reinforcements and drain the shared health bar.

In NPC battles, lightning hits build charge on either active Shakémon. A higher charge increases the chance of a lightning strike. Charge fades on the bench, and the incoming partner does not inherit a pending strike.

For 33 tested early-chapter variants, an enemy hit that empties the stance meter starts gradual recovery. Spending the last point on a move does not start recovery. The companion can switch out or use an affordable move, and incoming hits can still deal HP damage. During the middle of the Ice Butcher’s rightward leaping attack, incoming hits leave it with at least 1% Killing Intent. Hits before or after that window can break its stance. Its Poison Mist lasts 15 seconds and can be cast again after 20 seconds. Breaking its stance disperses the mist. Targets within 2.5 metres take poison damage according to their resistance. Soul’s Agarwood Prayer Beads shorten the recovery time. Four shield-bearing variants can lose HP while their shields are intact. Ordinary attacks can drain their stance starting with the hit after their shield breaks.

Poison Shot fires nine bolts. Each hit contributes half the companion’s Attack to poison buildup before boss resistance. The volley ends when the boss changes phase or enters its finishing sequence. The Hunt starts his second phase with a fresh status meter. Xiaoxue is immune to poison, but the physical part of each bolt can damage her shared health bar.

Poison Barrage targets the ground beneath the opponent. Its two-metre poison patch deals damage every 0.2 seconds while a target stands in it. Switching out the caster leaves the patch in place. A boss phase change clears it. Where two patches overlap, the earlier one deals damage until it expires. Poison Shot becomes the free attack while Barrage recharges. The battle HUD shows the poison stage. Benched companions take no poison damage while its duration runs down. Some volleys still reach the next poison stage at a different hit from the original game.

The dog, the crow and the child vessel can run out of Killing Intent without triggering a stance break or a break-healing accessory. Dismiss the game’s equipment pickup page before challenging an NPC.

The fist, saber and staff variants of the golden automaton enter battle with a metallic coating. Weapon hits wear it down, and Soul’s shield-breaking accessory increases that wear. Lightning deals extra damage through the coating. Fire and poison buildup have no effect while it holds. Breaking the coating costs the automaton HP and empties its stance meter. Its clothing returns to its original appearance, even if it switches out and back in.

With the Dance Fan (舞扇) equipped on Soul, supported companion strikes gain damage using travel distances recorded from the original attack in a reference encounter. Each hitbox or projectile takes its own value when created. The bonus caps at 40%, or 60% after refinement.

The combo cost charm (正气凌然) reduces the Killing Intent cost of companion special combos by 15%, or 30% when refined. A 2-point move costs 1.7 or 1.4. The move menu shows its cost, and a multi-hit combo pays once.

Two of Soul’s accessories affect companion special combos. The damage charm (残破容器) adds 15% damage, or 25% when refined, to every hit of a combo that spends Killing Intent. If medicine waives the cost, damage stays at its usual value. The stance charm (独孤绝印) adds 8% or 15% to the Killing Intent drained by special combos, including free casts.

A companion at full HP can still use Green Serpent Brew from Items to clear a freeze, frost buildup, or paralysis buildup. It costs one battle charge unless an accessory saves the charge.

High frost buildup drains the active companion’s HP down to a minimum of 1. Switching out stops the ongoing damage. Frost hits also briefly slow attacks. Higher buildup at impact takes longer to shake off.

In this local candidate, four companion moves can build up frost on bosses. A raised shield blocks their frost buildup from the front. A frozen boss skips its action while other combatants can still act. Both phases of the waterfall encounter and Stone Hand Iron Fever can freeze. When Xiaoxue freezes, her active allies can still attack your companion.

Frost buildup, freezing and frost resistance appear beside the boss’s health bar. An assist attack can still land after you switch companions if its hit window is still open. If your spiked shield defeats an assisting enemy while your refill-on-kill medicine is empty, you regain one charge to use in the same battle. Soul keeps his original inventory charges.

When several enemies attack, each one that strikes the spiked shield from the front in melee takes recoil. If Soul wears an accessory that boosts damage against mounted enemies, the bonus depends on whether that attacker is mounted at the moment of contact.

If a boss or an ally starts speaking, you can take your time choosing a command and hear the rest of the line. Subtitles follow the game's setting. When a caption is visible, battle messages move up to leave room for it.

Once axe-wielding Peng Meng joins your party, choose **Peng Meng’s Axe Throw** from his moves. It costs half his maximum killing intent and hits three times on a successful grab. The sequence stops dealing damage if the target falls or the boss changes phase.

In Chapter 1, Peng Meng and Hua each have dialogue tied to their grabs. Whether you hear it depends on how the grab plays out. When either of Peng Meng’s two grabs or Hua’s grab lands, the original camera follows your active companion through Soul’s reaction. The Hunt’s hook at the waterfall and the wrestler’s throw in the forest also use their original cameras. After the grab, control returns to the turn menu. Soul keeps his current HP.

When you return to the forest in Chapter 8, Hua Qianxiao can pin your active companion down and deliver his drinking line in the original close-up. Jing Ye has a line of his own when his blood-draining grab connects. With subtitles enabled, the speaker’s name and words appear below the battle message.

The turn menu closes while Jing Ye dismounts or falls from his horse. It returns automatically when the animation ends. Both sides keep their remaining HP.
When his HP drops below 60% while mounted, Jing Ye can start to dismount and then fall. If the fall interrupts the dismount before his voice cue, that line is skipped.

Your companion’s moves can also stagger Peng Meng by depleting his native Killing Intent. He has a line for the first stagger and a different one if he recovers and you stagger him again in the same fight. If the fight moves outside the starting area, the final blow returns both fighters to their opening positions for the original execution.

After the Chapter 1 Red House battle, collect all three rewards. Before quitting, save at a bell or travel to another bell to keep both the Puppet Scavenger and the quest items.

**Remove or roll back.** Exit the game and move the mod folder outside Mods. Back up your current saves before restoring an earlier mod and its matching save-folder backup. Restoring a save takes you back to the progress in that backup. If the six slots are missing, check the mod directory for an extra folder level and look for the version marker in UE4SS.log.

**Known issue**  GPU timeouts and an intermittent access violation on exit (0xC0000005) have occurred both with the mod installed and with it removed. The cause is unknown.

A player tested these controls with a physical controller in RC8 and RC9. Hold **L3** while talking to the old beggar to challenge him. Press **A** to confirm your lead or equip a companion. Press **B** to return from companion selection to the same equipment slot, or from the move list to the turn menu.

Talk to a challengeable NPC and press **H** or hold the left stick button (**L3**) to battle. At the Chapter 1 relay station, challenge the smith while she is speaking and the challenge prompt is visible. The prompt disappears when the shop choices open. Each NPC awards Soul Remnant Dust on your first victory against them in that save. Rewards rise by chapter, from **50–450 in Chapter 1** to **600–1,000 in Chapter 2**. Rematches, losses and retreats award no dust.

If your active partner falls on the hit that triggers a boss phase, choose a surviving partner after the transition. If the whole team falls, you regain control of Soul in the original fight.

## 日本語

### 導入と更新

UE4SSを初めて使う場合は、ゲームに対応するローダーを `platform/steam/PBZ.exe` と同じフォルダーに配置します。一度起動し、`platform/steam/ue4ss/UE4SS.log` が作成されたことを確認してから、シャケモンを導入してください。本作向けパッケージにはゲーム専用設定が含まれます。 [本作用UE4SSパッケージ](https://github.com/KintaroModding/ue4ss/releases/tag/v4.0.0) · [UE4SS 配布ページ](https://github.com/UE4SS-RE/RE-UE4SS/releases) · [導入ガイド](https://docs.ue4ss.com/installation-guide.html)

**Steam ビルド 26936481**　ゲームを終了し、`platform/steam/ue4ss/UE4SS_Signatures/` をバックアップしてから、上流版の `GNatives.lua` と `GUObjectArray.lua` をそこに配置してください。開発版ではローダー 3b4aec5a とこの設定で、セーブの読み込みと第二章の NPC 対戦を確認しました。 [検証済みの上流設定](https://github.com/UE4SS-RE/RE-UE4SS/tree/ef15eba8864a6f0d03c218a320bb8c595e2d4ed6/assets/CustomGameConfigs/Phantom%20Blade%20Zero/UE4SS_Signatures)

**導入**　ゲームを終了し、Steamの「管理 → ローカルファイルを閲覧」でインストール先を開きます。`ProjectPBZ/Saved/SaveGames/Steam/<アカウントID>/`をフォルダーごとバックアップします。更新時は旧版のShakemengフォルダーもModsの外に保管します。

本体ファイル `Shakemeng-v0.205.zip` を展開し、`Shakemeng`フォルダーを`platform/steam/ue4ss/Mods/`に入れます。`Mods/Shakemeng/enabled.txt`と`Mods/Shakemeng/Scripts/main.lua`があれば配置完了です。起動後、Modsと同じ階層のUE4SS.logで`Duel prototype v0.205 registered`を確認できます。ゲームの表示言語を日本語にすると、MODも日本語になります。

タイトル画面に `{ButtonText}` が表示され、旧版の自由マップ転移 MOD を導入している場合は、ゲームを終了し、`ProjectPBZ/Content/Paks/~mods/` の `zFreeMapTeleport_999_P` の3ファイル（.pak、.ucas、.utoc）をゲーム外にバックアップしてください。テスト環境ではこれでロードと第二章の対戦ができました。

### 捕獲・編成・対戦

対戦中は、コマンドの行を左クリックで選び、右クリックで一つ前の画面に戻れます。手持ちが6体でも操作は同じです。メインのコマンド画面で右クリックすると、撤退の確認画面が開きます。

**捕獲と編成**　セーブを読み込み、**1**または**A／×**で殺気印を受け取ります。未捕獲の敵や強敵に処刑の表示が出たら、画面に示されたボタン（初期設定はキーボードの **E**、コントローラーの **B／○**）を押します。殺気印の演出が終わると捕獲できます。別の姿はそれぞれ捕獲でき、捕獲済みの姿では通常の処刑が再生されます。そのセーブで初めて捕獲すると「シャケモンゲットだぜ！」と表示されます。**1**、**A／×**、またはマウスのクリックで閉じます。「装備」タブを開き、装飾品の下にある6枠から出撃枠を選び、肖像を選んで編成します。コントローラーでは **A／×** で枠を開き、もう一度 **A／×** で仲間を決定します。選択画面で **Esc**または**B／○** を一度押すと、変更せずに元の枠へ戻ります。編成済みの仲間を選ぶと枠が入れ替わります。少なくとも1体を編成してください。図鑑は本編のものを使います。進行は鈴でセーブします。

ロード直後に「読み込み中」や「編成を再読み込み中」と表示されたら、装備画面のままお待ちください。データを読み込むと、編成済みの仲間のアイコンが自動で表示されます。

**戦闘**　仲間がいない場合は案内を閉じると通常戦闘が続きます。対応するボス戦が始まったら、最初に出す仲間を選んでください。数字キーかコントローラーでコマンドを選びます。コマンドを決めると、画面下のメッセージは行動に合わせて自動で進みます。重要な結果は長めに表示されるので、行動のたびに決定ボタンを押す必要はありません。ボス単独の通常ターンでは、コマンドを選んでから、双方の技と結果が表示され、コマンド選択に戻るまで、本編の時間は止まったままです。援軍が参戦したとき、すでにつかみ技が決まっているとき、物語の演出や状態効果の処理が始まったときは、その進行に必要な時間が流れます。通常攻撃の殺気消費はゼロです。技ごとに殺気を消費し、交代には1ターンかかります。撤退すると、ボスの残りHPを引き継いで通常戦闘に戻ります。段階移行、援軍の出現条件、会話は本編に従います。序章のボスは捕獲できません。追命との最初の馬車戦は通常のアクション戦闘です。

技・交代・道具の画面で **B／○** を押すと、直前のコマンドを選んだ状態で戦闘メニューに戻ります。最初の仲間を選ぶ画面や戦闘メニューで **B／○** を押すと、撤退の確認画面が開きます。もう一度 **B／○** を押すと撤退を取り消せます。

味方の援軍は、本編と同じ条件を満たすと参戦し、本編のAIで行動します。援軍は6枠の出撃メンバーには含まれません。プレイヤーは場に出ているシャケモンに指示を出します。

ローカル開発版の「道具」では、魂が入手したすべての薬瓶を選べます。6種類以上ある場合はページを切り替えます。使うと、その対戦での使用回数が1回減り、場に出ているシャケモンに薬の効果がかかります。魂が装備している装飾品による最大HP、与ダメージ、薬の回復量などの補正は、交代して出てくる仲間にも適用されます。薬でガードブレイクを解除する装飾品を魂が装備していれば、ガードを崩された仲間はHPが満タンでも薬を飲んで殺気を全回復できます。周回で解放される装飾品の与ダメージ、被ダメージ軽減、殺気上限の補正も引き継ぎます。 新しい対戦では、魂が使い切った薬も本来の上限回数まで使えます。ボスの段階移行では残り回数を引き継ぎ、撤退して再挑戦すると上限に戻ります。

阿花が「後退集花」を使うと、六枚の花びらが発動時に相手のいた地点へ渦を巻きながら集まります。花びらに触れるとダメージを受け、最後に花陣の中心が炸裂します。最初の斬撃が外れても、阿花を交代させても花陣は残ります。炸裂までの秒数は相手側のステータス欄に表示されます。

ローカル開発版では、魂が「神奇刀鞘」を装備してメイン武器を切り替えると、場にいるシャケモンが攻撃で受けるダメージが2秒間25%減ります。強化後は3秒間40%減ります。効果中に通常攻撃を受けると、ダメージを受けてもその場に踏みとどまります。交代した仲間にも残り時間が引き継がれます。

魂が装備した武器種別のダメージ強化アクセサリーは、対応する仲間の攻撃にも有効です。双斧の斬撃と投擲、黄衣の暴徒の棍棒攻撃、阿花の大刀による斬撃で確認しました。上昇率は通常10%、強化後18%です。

魂が開光玉佩を装備していると、場にいる仲間が薬を飲んだときに回復、火炎の息、毒霧、混沌の火球のいずれかが発動します。精錬後は自爆することもあります。火炎の息と毒霧は使った仲間にもダメージを与えます。毒の継続ダメージではHPが1残ります。

魂が「混沌の狂戒」を装備すると、場にいるシャケモンは自分が混沌の燃焼で削った殺気の50％を回復します。「改」は75％、「極」は100％です。回復量はそのシャケモンの殺気ゲージに換算され、端数は繰り越されます。

魂が凝血符を装備すると、仲間6体の出血確率と大出血の蓄積量がともに50％下がります。強化後は80％です。青影魅の2枚の飛刃にはそれぞれ出血判定があります。出血は3秒間続き、重ねて付与できます。大出血の蓄積が上限に達すると、すぐにダメージを受けます。「雪と血」を装備すると、相手が流血している間、仲間の物理・属性ダメージが上がります。その相手が攻撃中なら、受ける出血ダメージも増えます。

殺気の回復を早める頭巾を魂が装備すると、薬の持続効果による殺気回復量が15％、強化後は30％増えます。魂の装飾品の効果は出戦枠の6体すべてに適用されます。狂医は吸血の突きか牢獄の罠を当てると、自身の最大HPの4％を回復します。

魂が「活木符」を装備すると、飛刃で歌姫の人形や黄金の刺客人形を出血させられます。この相手への大出血の蓄積は通常の符で基準値の50％、強化後は70％です。炎の犬には効きません。

魂が「碧血雲天」を装備していると、場にいるシャケモンが1秒以内に3回命中させたあと、2秒間、物理・属性ダメージが15％上がります。「改」は25％、「極」は35％です。再発動までは通常5秒、強化後は4秒です。対応する連撃は一撃ずつ判定されます。青影魅は近接で4回斬ったあとに飛刃を2枚放ちます。棘の盾で反撃を受けるのは最初の4撃です。ボスが次の段階に移ると連撃が止まります。 毒弾の連射中に発生した毒ダメージも「碧血雲天」の連続ヒットに数えます。未精錬でも、9連射の3発目から与ダメージが上がることがあります。 交代後も毒ダメージは毒を与えた仲間の命中として数えます。敵のHPが1になると、それ以降の毒では連続ヒットも、最後の命中からの経過時間も更新されません。

魂が聚宝盆を装備すると、NPCに初めて勝った際の魂塵が10％増えます。精錬後は20％です。初勝利報酬はNPCごとに各セーブで1回受け取れます。ゲームを終了する前に別の鈴へ移動すると、魂塵と初勝利の記録が保存されます。

魂がジャストガード後の攻撃を強化する腕当てを装備している場合、その効果が続く間は仲間の与ダメージも20％増えます。効果は2秒間で、精錬すると3秒間・30％に強化されます。連撃は一撃ごとの命中時刻で判定します。

峨眉刺の仲間は、殺気を消費するか削られると、2秒後から毎秒1目盛りずつ自然回復します（最大10目盛り）。魂が紅入れを装備すると待ち時間は1秒、精錬後は0.2秒になります。再び殺気を失うと、その時点から待ち時間を数え直します。赤衣の女剣士の回復速度は峨眉刺と同じです。魔淵の龍柱・弐は1秒後から毎秒2目盛り回復します。笠をかぶった峨眉の剣士、氷剣の峨眉、黄衣の暴徒の殺気は自然回復しません。

味方の仲間、NPCの仲間、本編のボスには同じダメージ計算を使います。各段の基本値は、その姿の原作の攻撃力 × 2.5 に技の倍率をかけた値です。もともと殺気を消費しない攻撃の直接ダメージはその6割です。盾を構えていない相手に全段当てても通常攻撃以下だった、殺気を消費する攻撃専用の技は、直接ダメージを引き上げています。行動を封じる技や、殺気を大きく削る技、盾を構える技にはそれぞれの効果があります。青装束の長槍の暴徒同士（HP500、盾・ダメージ補正なし）なら、通常攻撃は180ダメージで3回、技一覧の消費ゼロの攻撃は150ダメージで4回当てると倒せます。「押しのけ突き」は殺気2で225ダメージ、「後退突き一」は殺気3で245ダメージです。相手の残りHPが220なら、通常攻撃では40残って反撃されますが、先に「押しのけ突き」を当てればその場で倒せます。鉄狂は殺気を4消費する二段技を両方当てると、盾を構えていないHP500の雑魚を一手で倒せます。

同じ姿の仲間に同じ装備効果がかかっていれば、NPC戦でも本編のボス戦でも最大HPは同じです。基礎HPの低い仲間は、ボス戦でも自分のHPで戦います。ボスや援軍の攻撃が仲間に当たると、その段階のボスのHP倍率でダメージを割ってから、仲間のHPを減らします。次の段階へは仲間の残りHPを引き継ぎます。本編で体力ゲージを共有する敵は、引き続き同じゲージを使います。

v0.205-rc9 以降は、自分やNPCトレーナーの仲間が通常攻撃を当てると、攻撃1回につき一度だけ殺気が上限までの範囲で2目盛り回復しますが、体勢を崩されて回復している間は従来のペースでのみ回復します。

体勢を崩されると、峨眉の剣陣、赤衣の女剣士、龍柱・弐は19秒で殺気が全回復します。笠・氷剣・NPCの峨眉剣士は21.5秒かかります。魂が沈香の数珠を装備すると回復時間が15％、精錬後は30％短くなります。

盾を持つ仲間は「戦闘」で「盾を構える」を選べます。そのターンは相手より先に盾を構え、正面からの物理攻撃を軽減します。棘のある盾に近接攻撃を当てると、攻撃した側もHPを失います。弓兵の「通常射撃」なら、矢の物理ダメージは軽減されますが、射手は棘のダメージを受けません。仲間の荊野と馬賊は背中の盾を左手に持ち替えて防御します。次のターンに別の行動を選ぶと、盾を背中に戻します。

ローカル開発版では、仲間とNPCが繰り出すシャケモンの盾に、それぞれ耐久値があります。盾が壊れると、その対戦中は交代して場に戻っても盾を構えられません。棘の盾を壊した一撃には反動ダメージがありません。魂が盾破壊の護符を装備すると、仲間の攻撃で削れる盾の耐久値が50％増え、精錬後は100％増えます。荊野戦では原作の盾の耐久値が減り、撤退してもその値が引き継がれます。

魂が処刑後に与ダメージを高める装飾品を着けていると、仲間にも効果が及びます。通常は1段階につき5%で最大2段階、強化後は1段階につき10%で最大3段階です。仲間を交代しても残り時間を引き継ぎます。氷耐性の装飾品は氷属性の直接ダメージを50%、強化後は80%軽減します。

このテスト版では、仲間の4種類の技でボスに凍結値を蓄積できます。正面からの攻撃を盾で防ぐと、その技の凍結値は蓄積しません。凍結したボスは行動を休み、援軍はそれぞれ行動できます。大瀑布の追命は両形態とも凍結し、鉄狂も凍結します。小雪が凍結していても、動ける敵の援軍は場に出ている仲間を攻撃できます。

金色の暗殺人形の踏み込み蹴りには物理と雷のダメージがあります。魂が属性威力を高める装飾品を装備すると仲間が与える雷ダメージが増え、雷耐性の装飾品を装備すると仲間が受ける雷ダメージが減ります。

ボス戦では、雷属性の攻撃が命中した相手に落雷の蓄積値がたまります。魂が「月雷華灯」を装備していると、落雷は周囲の敵にも当たります。小雪戦では増援にも命中し、共有の体力ゲージが減ります。

NPC戦では、場に出ている味方と相手のどちらにも落雷蓄積が表示されます。蓄積が多いほど落雷しやすくなります。控えに戻った後も蓄積は減り続け、交代で出た仲間に落雷が引き継がれることはありません。

序盤で検証した33種の仲間は、敵の攻撃で殺気が尽きると少しずつ回復します。技の消費で殺気を使い切っても、この回復は始まりません。回復中も交代や、残りの殺気で足りる技を使えます。攻撃を受けるとHPは減ります。氷封の人屠は右に跳びかかる技の途中で攻撃を受けても、殺気が1％残ります。その前後に攻撃を受けると体勢を崩します。毒霧は15秒間続き、発動から20秒後に再使用できます。体勢を崩されると霧が晴れます。範囲は2.5メートルで、毒ダメージは相手の耐性に応じて変わります。魂が沈香の数珠を装備すると、仲間の回復時間が短くなります。盾持ちの4種は盾が残っていてもHPへのダメージを受けます。通常攻撃で殺気を削れるのは、盾が壊れた次の一撃からです。

「毒弾」は9発の連続攻撃です。1発ごとに仲間の攻撃力の半分を基準に、ボスの毒耐性を反映して蓄積値を計算します。形態移行やとどめの演出が始まると、残りの弾は止まります。追命の第二形態では毒の蓄積も最初からです。小雪には毒が効きませんが、弾の物理ダメージで共有HPを削れます。

毒弾連射は相手の足元で爆発します。半径2メートルの毒だまりにいる間は0.2秒ごとにダメージを受けます。使い手が交代しても毒だまりは残り、ボスの形態移行で消えます。毒だまりが重なった場所では、先にできた方がダメージを与えます。それが消えると、もう一方が効き始めます。再使用までの間は、通常攻撃で毒弾を使えます。HPの横に毒の段階が表示されます。控えにいる間も毒の残り時間は減りますが、毒ダメージは受けません。一部の連続攻撃では、原作と毒の段階が上がるタイミングが異なります。

狂犬、カラス、子どもの器は殺気が尽きても破防せず、破防時の回復効果も発動しません。装備の入手画面を閉じてからNPCに対戦を申し込んでください。

拳・刀・棍を使う金色の人形は、金属の被膜をまとって登場します。武器を当てると耐久値が減り、魂が盾破壊の護符を装備すると早く壊せます。被膜がある間は雷のダメージが増え、炎と毒の蓄積は効きません。被膜が壊れるとHPが減り、殺気も尽きます。衣服は元の色に戻り、その戦闘中に交代しても破壊されたままです。

魂が「舞扇」を装備すると、対応する仲間の技は、本編の実機で計測した移動距離に応じてダメージが増えます。攻撃判定や飛び道具が発生した時点の値を、一段ごとに使います。上限は通常で40%、精錬後は60%です。

魂が「正気凌然」を装備すると、仲間の特殊連撃に必要な殺気が15%、精錬後は30%減ります。通常2の技なら消費は1.7または1.4となり、技の一覧で確認できます。多段攻撃でも消費は1回です。

魂が「残破容器」を装備すると、仲間が殺気を消費した特殊連撃の全段でダメージが15%、精錬後は25%増えます。薬で消費が免除されたときは通常のダメージです。「独孤絶印」装備時は特殊連撃で相手の殺気を削る量が8%、精錬後は15%増えます。こちらは殺気を消費しなくても有効です。

凍結の蓄積が高いと、場に出ているシャケモンのHPが少しずつ減ります。このダメージではHPが1残ります。控えに戻れば継続ダメージは止まります。氷の攻撃を受けると、一時的に技の動きも遅くなります。命中時の蓄積が高いほど、元の速さに戻るまで時間がかかります。

出撃中の仲間はHPが満タンでも「道具」から青蛇薬剤を使えます。凍結を解除し、凍結や麻痺の蓄積を取り除きます。装飾品の効果で消費を免れた場合を除き、その戦闘での使用回数を1回消費します。

ボスのHP欄には凍結の蓄積、凍結中、凍結耐性が表示されます。仲間を交代したあとも、敵の援軍の攻撃判定が残っていれば命中します。不尽水を使い切ったあと、棘盾の反撃で敵の援軍を倒すと、その戦闘で使える回数が1回分戻ります。魂の所持品の残り回数は別に管理されます。

複数の敵に囲まれても、仲間の棘盾を正面から近接攻撃した敵にはそれぞれ反撃ダメージが入ります。魂が騎乗中の敵へのダメージを高める装飾品を着けていれば、盾に当たった時点で騎乗していた敵にその効果が乗ります。

ボスや援軍が話し始めたら、コマンドを選びながら台詞を最後まで聞けます。字幕はゲーム本編の設定に従います。字幕の表示中は、文字が重ならないようにバトルメッセージの位置が上がります。

斧を持つ彭猛を仲間にすると、技一覧から「彭猛の斧投げ」を選べます。殺気の最大値の半分を消費し、つかみに成功すると3回攻撃します。途中で相手が倒れるか、ボスが次の段階に移ると、残りの攻撃は発生しません。

第1章の斧使いと花嫁には、つかみ技の成否に応じて聞ける台詞があります。斧使いの2種類の投げ技や花嫁のつかみ技が決まると、本編のカメラに切り替わります。場に出ている仲間が、魂と同じ受け身を取ります。大瀑布で追命の鎖鎌につかまったときや、森で鉄狂の投げ技を受けたときも、本編のカメラに切り替わります。演出が終わるとコマンド選択に戻り、魂のHPは維持されます。

第8章で森を再訪すると、花千笑が出撃中の仲間を押さえ込み、本編のカメラ演出で酒を勧めることがあります。荊野にも、血を吸うつかみ技が決まったときの台詞があります。字幕をオンにすると、バトルメッセージの下に話者名と台詞が表示されます。

荊野が馬から降りる時や落馬した時は、コマンドがいったん閉じます。動作が終わると自動でコマンドに戻り、双方の残りHPを引き継いで戦闘が続きます。
騎乗中の荊野のHPが6割を切ると、馬から降りかけたところで落馬することがあります。台詞が入る前に落馬すると、その台詞は流れません。

斧使いとの対戦では、仲間の技で相手の殺気を削れます。体勢を崩すと専用の台詞が流れます。同じ戦いで立ち直った相手の体勢をもう一度崩すと、別の台詞が聞けます。開戦エリアの外でとどめを刺すと、二人は開戦時の位置に戻り、本編の処刑が始まります。

第1章の赤い家で戦闘を終えたら、3つの報酬をすべて受け取り、ゲームを終了する前に鈴でセーブするか、別の鈴へ移動してください。次にロードしたときも、仲間にしたボスとクエストアイテムが残ります。

**削除・復元**　ゲーム終了後、ShakemengフォルダーをModsの外に移します。以前の状態へ戻す場合は現在のセーブを別途保存し、旧版と同じ時点のセーブ一式を戻してください。六つの枠が表示されない場合はフォルダーの二重配置とUE4SS.logのバージョン表示を確認してください。

**既知の問題**　一部の環境で、GPUタイムアウトやゲーム終了時のアクセス違反（0xC0000005）が発生しています。どちらもMODを導入した状態と外した状態で記録されており、原因は特定されていません。

RC8・RC9で、プレイヤーが実際のコントローラーで操作を確認しました。老いた物乞いとの会話中に **L3** を長押しすると対戦が始まります。**A** で先発や編成する仲間を決定できます。**B** を押すと、編成の選択画面からは元の装備枠に、技一覧からはそのターンのコマンドに戻ります。

挑戦できるNPCに話しかけ、**H**を押すか、左スティックボタン（**L3**）を長押しすると対戦できます。第1章の宿場では、鍛冶師の台詞と挑戦の案内が表示されている間に挑戦してください。店の選択肢が開くと案内は消えます。各NPCに初めて勝つと、魂が魂塵を受け取ります。第1章は**50～450**、第2章は**600～1,000**で、その後も章ごとに増えます。同じセーブでの再勝利、敗北、撤退では報酬を受け取れません。

ボスの段階移行を引き起こした一撃で味方が倒れた場合、演出後に控えの仲間を選べます。全員が倒れた場合は、演出後に魂を操作してそのまま戦います。

## NPC 首胜奖励 · First-win rewards · NPC初勝利報酬

首胜金额取决于 NPC、所在地区和当地剧情进度。第三章在失心村和「守门的村民」交谈，看到挑战提示后开战，首次打赢可得 1,360 意识尘埃。剧情人物换了地点，原存档仍记得你赢过他。下表列出各章的奖励范围。第十一章断魂山的冰剑峨眉可以从同一张大地图的断魂崖带来青影魅。她坐在雪地里时，走到她身旁，等挑战提示出现后按 H 或长按 L3。首次战胜她时，魂获得 10,350 意识尘埃。

The NPC, region and local story progress determine the amount. In Chapter 3, talk to the villager guarding the gate and use the challenge prompt. Your first win earns 1,360 Dust. The same save remembers a victory even when a story character moves. The table lists the reward range for each chapter. The ice swordswoman in Chapter 11 can bring a cyan Yingmei from the neighbouring cliff. When she is sitting in the snow, approach her and press H or hold L3 at the prompt. Her first-win reward is 10,350 Dust.

初勝利の報酬額は、相手と地域、その地域の物語の進行度で決まります。第3章では、村の門を守る村人に話しかけ、挑戦の案内が出たら対戦できます。初勝利で獲得する魂塵は1,360です。物語の登場人物が別の場所に移っても、同じセーブでは初勝利の記録が引き継がれます。下表は各章の報酬額の範囲です。第11章の断魂山にいる氷剣の峨眉は、隣の断魂崖から青影魅を連れてきます。雪の上に座っている彼女に近づき、案内が出たら H を押すか L3 を長押ししてください。初勝利の報酬は魂塵10,350です。

| 章 · Chapter | 意识尘埃 · Remnant Dust · 魂塵 |
| ---: | ---: |
| 1 | 50–450 |
| 2 | 600–1,000 |
| 3 | 1,250–1,650 |
| 4 | 2,000–2,400 |
| 5 | 2,850–3,250 |
| 6 | 3,800–4,200 |
| 7 | 4,850–5,250 |
| 8 | 6,000–6,400 |
| 9 | 7,250–7,650 |
| 10 | 8,600–9,000 |
| 11 | 10,050–10,450 |
| 12 | 11,600–12,000 |

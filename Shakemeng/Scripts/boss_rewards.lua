-- Each encounter uses the native final-form kill record and its own reward.
local iron = {
    map="/Game/Maps/B03/PBZ_Fujizhilin_WP.", key="BP_Monster_LuanShi", weapon="TieGongZhuQuanTao",
    final="/PBZCombatAsset/ActorData/Mobs/Luanshi/BP_Monster_LuanShi.BP_Monster_LuanShi_C",
    species="LuanShi", name="拳痴：铁狂",
}
local hook = {
    map="/Game/Maps/B02/PBZ_Xigu_WP.", key="BP_Monster_HookMan_P2", weapon="ShachiHook",
    first="/PBZCombatAsset/ActorData/Mobs/048_HookMan/BP_Monster_HookMan.BP_Monster_HookMan_C",
    final="/PBZCombatAsset/ActorData/Mobs/051_HookMan_P2/BP_Monster_HookMan_P2.BP_Monster_HookMan_P2_C",
    species="051_HookMan_P2", priorForm="048_HookMan", name="追命：六绝凶镰",
    arena={x=-64700,y=194000,z=-17800,radius=6000,height=2000},
}
local axe = {
    map="/Game/Maps/B02/PBZ_Xigu_WP.", key="BP_Monster_PengMeng_Axe", weapon="BrutalAxe",
    final="/PBZCombatAsset/ActorData/Mobs/044_PengMeng/BP_Monster_PengMeng_Axe.BP_Monster_PengMeng_Axe_C",
    species="044_PengMeng", name="斧老大：彭猛",
    nativeBreakDialogue=true,
    arena={x=-51000,y=260000,z=-24500,radius=4000,height=1500},
    execution={
        root="/PBZCombatAsset/ActorData/Mobs/044_PengMeng/Ability/Axe/Abilities/CA/",
        executor="GA_Hun_BEx_Common_PengMeng_V2", target="GA_Hun_BEd_Common_PengMeng",
    },
}
local bride = {
    map="/Game/Maps/B02/PBZ_Xigu_WP.", key="BP_Monster_AHua_GuiTouDao", weapon="GuiTouBlade", normalWeapon=true,
    retryAtOneHp=true,
    final="/PBZCombatAsset/ActorData/Mobs/042_AHua/BP_Monster_AHua_GuiTouDao.BP_Monster_AHua_GuiTouDao_C",
    species="042_AHua", name="新娘阿花",
    arena={x=-72268,y=211293,z=-19423,radius=4500,height=1500},
}
local changhong = {
    map="/Game/Maps/B09/PBZ_Houjie_WP.", key="BP_Monster_ChangHong_P2", weapon="ThunderSpear",
    first="/PBZCombatAsset/ActorData/Mobs/049_ChangHong/BP_Monster_ChangHong_Spear.BP_Monster_ChangHong_Spear_C",
    final="/PBZCombatAsset/ActorData/Mobs/053_ChangHong_P2/BP_Monster_ChangHong_P2.BP_Monster_ChangHong_P2_C",
    species="053_ChangHong_P2", priorForm="049_ChangHong", name="长鸿：雷电枪骑",
    arena={x=-254210,y=47550,z=-6264,radius=4200,height=1400},
}
local cangang = {
    map="/Game/Maps/B02/PBZ_Xigu_WP.", key="BP_Monster_MobMan_Elite_Sword", weapon="IronBlade", normalWeapon=true,
    final="/Game/RenewalContent/Actors/Mobs/Normal/BP_Monster_MobMan_Elite_Sword.BP_Monster_MobMan_Elite_Sword_C",
    species="016_MobManElite", name="痴狂暴徒：残钢",
    arena={x=-20580,y=291844,z=-26504,radius=3600,height=1400},
    clearedTag="ddsd.击杀.残钢",
    groupMembers={BP_Monster_GoldMaskMan_C=true,BP_Monster_IronMaskMan_C=true},
}
local moyuan = {
    key="BP_Monster_MoTian", item="TU_17001", clearedTag="lz.龙柱.龙柱试炼完成5",
    final="/PBZCombatAsset/ActorData/Mobs/067_MoTian/BP_Monster_MoTian.BP_Monster_MoTian_C",
    species="067_MoTian", name="暗魔天堡之主：魔渊",
    execution={
        root="/PBZCombatAsset/ActorData/Mobs/067_MoTian/Ability/ExE/",
        executor="GA_Hun_BEx_MoYuan", target="GA_Hun_BEd_MoYuan",
    },
    arenas={
        ["/Game/Maps/B02/PBZ_Xigu_WP"]={x=-39097,y=236476,z=10008932},
        ["/Game/Maps/B03/PBZ_Fujizhilin_WP"]={x=-26690,y=154369,z=10028601},
        ["/Game/Maps/B08_09_12_13/PBZ_Ximeng_WP"]={x=-232005,y=86704,z=10007819},
        ["/Game/Maps/B08_09_10/PBZ_Pangzhen_WP"]={x=14165,y=28454,z=100130013},
        ["/Game/Maps/HuanShuShiYiJi/PBZ_Huanshuyiji2_WP"]={x=-197140,y=-10017,z=10002277},
    },
}
local scavenger = {
    map="/Game/Maps/B02/PBZ_Xigu_WP.", key="BP_Monster_Scavenger",
    final="/PBZCombatAsset/ActorData/Mobs/043_Scavenger/BP_Monster_Scavenger.BP_Monster_Scavenger_C",
    species="043_Scavenger", name="活人偶清道夫",
    interlude="/PBZCombatAsset/ActorData/Mobs/QiShu/BP_Monster_QiShu_Bing.BP_Monster_QiShu_Bing_C",
    item="K_12002", clearedTag="quest.任务物品.获得红房子眼珠",
    arena={x=-84995,y=204668,z=2015851,radius=6500,height=1600},
}
local chilian = {
    map="/Game/Maps/B03/PBZ_Fujizhilin_WP.", key="BP_Monster_ChiLian_P2",
    first="/PBZCombatAsset/ActorData/Mobs/063_ChiLian_P1/BP_Monster_ChiLian.BP_Monster_ChiLian_C",
    final="/PBZCombatAsset/ActorData/Mobs/065_ChiLian_P2/BP_Monster_ChiLian_P2.BP_Monster_ChiLian_P2_C",
    species="065_ChiLian_P2", priorForm="063_ChiLian_P1", name="白赤练：献祭之蛇",
    -- Her native death passive listens for HP below 1% outside this attack state.
    finishFraction=.01, finishBlockedTag="CharacterState.Hitreact.Endure.Stand.Ultimate",
    finishLock="/PBZCombatAsset/Prototypes/GameplayEffects/GE_LockHealth.GE_LockHealth_C",
    clearedTag="achievment.镜碎蛇影无.完成",
    arena={x=18400,y=152200,z=-1950,radius=4800,height=1200},
}
local zhuobi = {
    map="/Game/Maps/B04_05/PBZ_Zhengdaodaying_WP.", key="BP_Monster_Zhuobi",
    final="/Game/RenewalContent/Actors/Mobs/Normal/BP_Monster_Zhuobi.BP_Monster_Zhuobi_C",
    species="Zhuobi", name="守门人拙壁", weapon="ZhuoBiDun", clearedTag="ljc.拙壁.击杀拙壁",
    arena={x=-34127,y=125213,z=-4301,radius=4400,height=1100},
}
local biyuan = {
    map="/Game/Maps/B04_05/PBZ_Zhengdaodaying_WP.", key="BP_Monster_BiYuan",
    final="/PBZCombatAsset/ActorData/Mobs/072_CanQu_BiYuan/BP_Monster_BiYuan.BP_Monster_BiYuan_C",
    species="072_CanQu_BiYuan", name="天玄派：毕远掌门残躯", weapon="RenOuQingTongJian", normalWeapon=true,
    clearedTag="bsmw.掌门本体.已解脱2", arena={x=-47100,y=104223,z=852,radius=4200,height=1300},
}
local bihai = {
    map="/Game/Maps/B04_05/PBZ_Zhengdaodaying_WP.", key="BP_Monster_CanQu_BiHai",
    final="/PBZCombatAsset/ActorData/Mobs/CanQu_BiHai/BP_Monster_CanQu_BiHai.BP_Monster_CanQu_BiHai_C",
    species="CanQu_BiHai", name="苦叶寺：碧海大师残躯", weapon="KuYeSiZhuChuan",
    clearedTag="bsmw.掌门本体.已解脱1", arena={x=-59002,y=105467,z=-2003,radius=4100,height=1300},
}
local yuzan = {
    map="/Game/Maps/B04_05/PBZ_Zhengdaodaying_WP.", key="BP_Monster_FemaleVessel_YuZan",
    final="/PBZCombatAsset/ActorData/Mobs/068_YuZan/BP_Monster_FemaleVessel_YuZan.BP_Monster_FemaleVessel_YuZan_C",
    species="068_YuZan", name="三号·乐师偶：“玉瓒”", weapon="CuiXinPiPa",
    clearedTag="ljc.人偶实验场弦者.战斗结束", arena={x=-62800,y=85800,z=-5900,radius=6800,height=1500},
}
local function elementalMaster(form, name, mask, item, map, x, y, z)
    local species = "QiShu_" .. form
    local key = "BP_Monster_" .. species
    return {
        key=key, final="/PBZCombatAsset/ActorData/Mobs/QiShu/"..key.."."..key.."_C",
        species=species, family="QiShu", name="灭法之法："..name, item=item,
        clearedTag="mfzf.面具."..mask, map=map,
        arena={x=x,y=y,z=z,radius=4200,height=1800},
    }
end
local pangzhen = "/Game/Maps/B08_09_10/PBZ_Pangzhen_WP."
local houjie = "/Game/Maps/B09/PBZ_Houjie_WP."
local nativeHealthLock = "/PBZCombatAsset/Prototypes/GameplayEffects/GE_LockHealth.GE_LockHealth_C"
local function pangzhenBoss(folder, form, species, name, tag, x, y, z, reward)
    local key = "BP_Monster_" .. form
    return {
        map=pangzhen, key=key, species=species, family=species~=folder and folder or nil,
        final=("/PBZCombatAsset/ActorData/Mobs/%s/%s.%s_C"):format(folder,key,key),
        name=name, clearedTag=tag, item=reward and reward.item, combinedItem=reward and reward.combinedItem,
        weapon=reward and reward.weapon, normalWeapon=reward and reward.normalWeapon,
        finalHealthLock=reward and reward.finalHealthLock, groupMembers=reward and reward.groupMembers,
        arena={x=x,y=y,z=z,radius=4500,height=1600},
    }
end
local regionalBosses = {
    pangzhenBoss("060_GuiChai_Yellow","GuiChai_Yellow_MoDao","GuiChai_Yellow_MoDao","鬼差高手：斩骑",
        "pz.击杀.鬼差斩骑",-183873,119290,-4134),
    pangzhenBoss("060_GuiChai_Yellow","GuiChai_Yellow_ShuangGou","GuiChai_Yellow_ShuangGou","鬼差高手：勾魂",
        "pz.击杀.鬼差勾魂",-165827,98270,2086),
    pangzhenBoss("070_GuiChai_Cyan","GuiChai_Cyan_ShuangYue","GuiChai_Cyan_ShuangYue","鬼差高手：断肠",
        "pz.击杀.鬼差断肠",-51821,13291,2232,{weapon="TianShaShuangYue",normalWeapon=true}),
    pangzhenBoss("008_GreatBladeMan","HuoDaoDuiZhang","HuoDaoDuiZhang","火刀：祝原",
        "pz.杀气塔.击杀火刀队长",-176311,76554,3011337,{item="TU_150012",combinedItem="TU_15001"}),
    pangzhenBoss("073_YanQianSui","YanQianSui","073_YanQianSui","琴女烟千岁",
        "mgxl.击杀.烟千岁",-124130,73062,740,{item="I_08002"}),
    pangzhenBoss("035_HuaShan","HuaShan_RedTroop_BigBro","HuaShan_RedTroop_BigBro","悲痛欲绝的阿瑾",
        "pz.击杀.再会兄长怪物",-67612,78394,738,{
            item="TU_11006", finalHealthLock=nativeHealthLock, groupMembers={BP_Monster_HuaShan_RedTroop_Soldier_C=true},
        }),
    elementalMaster("Huo","炎茹","炎茹","K_05003","/Game/Maps/B04_05/PBZ_Zhengdaodaying_WP.",-48549,97967,2001485),
    elementalMaster("Du","蛊鹤","蛊鹤","K_08001",pangzhen,-74350,25193,2000876),
    elementalMaster("Bing","寒岁","岁寒","K_16001",pangzhen,-179775,-2549,2001017),
    elementalMaster("Lei","雷婷","雷婷","K_12001",houjie,-265087,87942,1992864),
    {
        map=houjie, key="BP_Monster_YouLong_SecondBrother", species="YouLong_SecondBrother", family="056_YouLong",
        final="/PBZCombatAsset/ActorData/Mobs/056_YouLong/BP_Monster_YouLong_SecondBrother.BP_Monster_YouLong_SecondBrother_C",
        name="水行帮主：游龙", weapon="YouLongTou", clearedTag="pz.击杀.游龙二帮主",
        arena={x=-273923,y=74157,z=-7993,radius=5200,height=1700},
    },
    {
        map=pangzhen, key="BP_Monster_YouLong_Harpoon", species="YouLong_Harpoon", family="056_YouLong",
        final="/PBZCombatAsset/ActorData/Mobs/056_YouLong/BP_Monster_YouLong_Harpoon.BP_Monster_YouLong_Harpoon_C",
        name="发狂的水行帮主：游龙", weapon="YouLongCha", clearedTag="pz.击杀.游龙帮主",
        arena={x=-107597,y=1051,z=743,radius=5200,height=1700},
    },
    {
        map=pangzhen, key="BP_Monster_DuYanBoss", species="059_DuYan", name="独眼弓客",
        final="/PBZCombatAsset/ActorData/Mobs/059_DuYan/BP_Monster_DuYanBoss.BP_Monster_DuYanBoss_C",
        weapon="DuYanGong", clearedTag="smrds.击杀.独眼弓客",
        arena={x=-9650,y=-1470,z=695,radius=5200,height=1700},
    },
    {
        map=houjie, key="BP_Monster_WuXuan", species="JiangJun", name="堕落将军武轩",
        final="/Game/RenewalContent/Actors/Mobs/Normal/BP_Monster_WuXuan.BP_Monster_WuXuan_C",
        weapon="TanLang", clearedTag="pz.火刀队长.杀气核心",
        arena={x=-216163,y=131252,z=-3931,radius=5000,height=1600},
    },
    {
        map=pangzhen, key="BP_Monster_FengXueDaoKe", species="FengXueDaoKe", name="风雪刀客",
        final="/PBZCombatAsset/ActorData/Mobs/FengXueDaoKe/BP_Monster_FengXueDaoKe.BP_Monster_FengXueDaoKe_C",
        weapon="BaiYing", normalWeapon=true, clearedTag="dhs.风雪刀客.seq播完",
        arena={x=-149486,y=-20369,z=725,radius=5900,height=1800},
    },
    {
        map=pangzhen, key="BP_Monster_GuiChai_Red_P2", species="075_GuiChai_Red_P2", priorForm="069_GuiChai_Red",
        first="/PBZCombatAsset/ActorData/Mobs/069_GuiChai_Red/BP_Monster_GuiChai_Red.BP_Monster_GuiChai_Red_C",
        final="/PBZCombatAsset/ActorData/Mobs/075_GuiChai_Red_P2/BP_Monster_GuiChai_Red_P2.BP_Monster_GuiChai_Red_P2_C",
        name="火流星：磷火意识", weapon="HuoLiuXing", clearedTag="pz.击杀.红衣鬼差P2",
        finalHealthLock=nativeHealthLock,
        arena={x=-169650,y=132650,z=-6129,radius=5200,height=1800},
    },
}
local danghui = {
    map="/Game/Maps/B04_05/PBZ_Zhengdaodaying_WP.", key="BP_Monster_Danghui",
    final="/PBZCombatAsset/ActorData/Mobs/DangHui/BP_Monster_Danghui.BP_Monster_Danghui_C",
    species="DangHui", name="操偶师：荡秽", weapon="CaoOuSiXian", item="I_05001",
    clearedTag="quest.幻术琵琶.收集琴头", arena={x=-25216,y=118431,z=2001896,radius=5500,height=1900},
}
local camp = "/Game/Maps/B04_05/PBZ_Zhengdaodaying_WP."
local ascent = "/Game/Maps/DengDingShanDao/PBZ_DengDingShanDao_WP."
local ximeng = "/Game/Maps/B08_09_12_13/PBZ_Ximeng_WP."
local duanhun = "/Game/Maps/B08_09_12_13/PBZ_Duanhun_WP."
local function actorPath(folder, form)
    local key = "BP_Monster_" .. form
    local base = folder and "/PBZCombatAsset/ActorData/Mobs/"..folder or "/Game/RenewalContent/Actors/Mobs/Normal"
    return base.."/"..key.."."..key.."_C"
end
local function arena(x, y, z)
    return {x=x, y=y, z=z, radius=4500, height=1600}
end
local function storyBoss(map, folder, form, species, name, site, tag, reward)
    local def = reward or {}
    def.map, def.key, def.final = map, "BP_Monster_"..form, actorPath(folder, form)
    def.species, def.name, def.arena, def.clearedTag = species, name, site, tag
    regionalBosses[#regionalBosses+1] = def
    return def
end
-- The second puppet uses a different actor and journal entry. Both bodies
-- share the named forest codex entry, which supplies the partner icon.
local forest = "/Game/Maps/B03/PBZ_Fujizhilin_WP."
local prologue = "/Game/Maps/B01/PBZ_WP_ZhuLinGuWu."
storyBoss(prologue,"055_ZuoShang_Young","ZuoShang_Young_Tutorial","055_ZuoShang_Young","少年左殇",
    arena(-103702,238706,-14540),"zlgw.少年左殇.死亡")
storyBoss(prologue,"054_ZuoShang","ZuoShang","054_ZuoShang","组织冥主：左殇",
    arena(-331331,249971,-13048),"rzgd.过场动画.老头对话",{restoresHealthOnDefeat=true})
storyBoss(prologue,"048_HookMan","HookMan_HorseCartCombat","HookMan_HorseCartCombat","猎杀者：追命（序章版）",
    nil,"rzgd.击败.钩者",{weapon="Tang",normalWeapon=true,family="048_HookMan"})
storyBoss("/Game/Maps/B02/PBZ_Xigu_WP.","YuCong","YuCong_FirstTime","YuCong_FirstTime","三张脸的诡异魔偶",
    arena(2719,286374,1999318),"xg.三头娃娃.挑战成功",{family="YuCong",item="I_01010"})
local puppetArena, puppetClear = arena(17678,153270,-2032), "fjzl.三头魔偶.击杀成就计数"
local puppetGroup = {
    {form="YuCong_Bing", name="“玉琮”：寒冰", spawner="BP_AISpawner_C_UAID_E89C25A75433A3D602_1516000262"},
    {form="YuCong_HunDun", name="“玉琮”：混沌", spawner="BP_AISpawner_C_UAID_E89C25A75433A5D602_1440794636"},
    {form="YuCong_WuLi", name="“玉琮”：钢刃", spawner="BP_AISpawner_C_UAID_E89C25A75433A5D602_1442751637"},
}
storyBoss(forest,"YuCong","YuCong","YuCong_P1","卅四号·混沌魔偶：“玉琮”",puppetArena,puppetClear,
    {first=actorPath("YuCong","YuCong_P1"),codexClass="BP_Monster_YuCong_P1_C",family="YuCong",
        weapon="CiGuHunDun",normalWeapon=true,branchWeapon="Long",nextGroup=puppetGroup})
for _, member in ipairs(puppetGroup) do
    member.class = "BP_Monster_"..member.form.."_C"
    storyBoss(forest,"YuCong",member.form,member.form,member.name,puppetArena,puppetClear,
        {family="YuCong",weapon="CiGuHunDun",normalWeapon=true,item="TU_150022",combinedItem="TU_15002"})
end
storyBoss("/Game/Maps/B03/PBZ_Fujizhilin_WP.","HuaQianXiao","HuaQianXIao","HuaQianXiao","剑痴：花千笑",
    arena(-132388,170745,-1490),"achievment.千杯散尽.完成",{weapon="ChiZheCanJian",normalWeapon=true})
storyBoss(forest,"045_JingYe","JingYe","045_JingYe","亡命徒：荆野",arena(-72484,169790,28),
    nil,{defeatedSpawner="PBZ_Fujizhilin_WPBP_AISpawner_C_UAID_E89C25A75434F16202_1670171278",
        phaseMontages={JingYe_Horse_Trans_man_Montage=true,SpearMan_Horse_FallOff_Montage=true},
        liveWeaponGroup="/Game/Maps/B03/PBZ_Fujizhilin_WP/_Generated_/DWMXU3XTXP9LU0AAT34MDS9X3.PBZ_Fujizhilin_WP:PersistentLevel.BP_MobDomain_C_UAID_E89C25A75434F16202_1670209279.MobGroup_0",
        weapon="ZhanMaBlade",normalWeapon=true})
storyBoss(camp,"057_WanJun","WanJun_JinGua","WanJun_JinGua","巨锤客：万钧",arena(21185,74920,6645),
    "zddy.运镜.获得金瓜后",{family="057_WanJun",weapon="JinGua"})
storyBoss(camp,"034_EMei","EMei_Sword_Top","EMei_Sword_Top","红衣女剑客",arena(21163,80620,10970),
    "zddy.击杀.红衣女剑客",{family="034_EMei"})
storyBoss(houjie,"058_MadDoctor","Maddoctor_Elite","Maddoctor_Elite","神医：谢秋冬",arena(-244921,97001,-1204),
    nil,{family="058_MadDoctor",medicine="Medicine_Recover",
        defeatedSpawner="PBZ_Houjie_WPBP_AISpawner_C_UAID_EC9161CFEDC068B202_1604296805",
        groupMembers={BP_Monster_EMei_ShuangCi_C=true,BP_Monster_EMei_Crossbow_C=true,
            BP_Monster_EMei_EMeiCi_C=true,BP_Monster_GuiChai_Black_TwinBlade_C=true}})
storyBoss(ascent,"008_GreatBladeMan","GreatBladeMan","008_GreatBladeMan","横刀：毕峰",arena(-62860,-57070,18273),
    "ddsd.击杀.横刀客",{weapon="HorizontalBlade",normalWeapon=true,
        finalHealthLock="/PBZCombatAsset/ActorData/Mobs/008_GreatBladeMan/GameplayEffect/GE_BladeMan_LockHealth.GE_BladeMan_LockHealth_C"})
storyBoss(ascent,nil,"MBossVariants","013_MBossVariants","荒行子：撕裂锯轮",arena(-60085,-98792,10037551),
    "achievment.血滴歧路.完成",{first=actorPath(nil,"MBoss"),firstArena=arena(-60711,-101845,29247),
        priorForm="012_MBoss",weapon="XueDiZi"})
storyBoss(camp,"027_XiaoXue","XiaoXue","027_XiaoXue","吞噬尸体的小雪",arena(-7121,68915,5257),
    "ljc.击杀.小雪",{item="R_03007"})
storyBoss(camp,"035_HuaShan","HuaShan_JianOu","HuaShan_JianOu","大师兄的绝望剑意",arena(29810,71414,6839),
    "zddy.剑阵.完成任务",{first=actorPath("035_HuaShan","HuaShan_Blue"),family="035_HuaShan",weapon="JianKeZhaoJiLing"})
storyBoss(camp,"074_WuLengShuang","WuLengShuang","074_WuLengShuang","软剑乌冷霜",arena(64858,66947,11882),
    "bsmw.击杀.乌冷霜",{weapon="SlitheringSword",normalWeapon=true})
storyBoss(camp,"YuBi","YuBi","YuBi","廿一号.剑偶：“玉璧”",arena(28124,56236,5891),
    "bsmw.剑偶.死亡",{weapon="BaiShanShuangJian",normalWeapon=true})
local lakeArena=arena(-68492,76364,789)
local lakeGuards={
    {class="BP_Monster_Yuu_C",spawner="BP_AISpawner_C_UAID_74563C6BC2BD12B902_1163530142"},
    {class="BP_Monster_TieGui_C",spawner="BP_AISpawner_C_UAID_74563C6BC2BD12B902_1168010143"},
}
storyBoss(camp,"064_MuXiaoKui_P2","MuXiaoKui_P2","064_MuXiaoKui_P2","沐小葵：铁玉女王",lakeArena,
    "ljc.沐小葵.战斗结束",{first=actorPath("062_MuXiaoKui","MuXiaoKui"),priorForm="062_MuXiaoKui",item="K_05002",
        branchHealthFraction=.25,branchTag="ljc.沐小葵.满足额外剧情条件",nextGroup=lakeGuards})
storyBoss(camp,nil,"Yuu","046_Yuu","少主护卫：玉妖",lakeArena,"ljc.沐小葵.战斗结束",
    {item="K_05002",normalWeapon=true,weapon="YuuBlade"})
storyBoss(camp,"Luanshi","TieGui","TieGui","少主护卫：铁鬼",lakeArena,"ljc.沐小葵.战斗结束",
    {family="LuanShi",item="K_05002",normalWeapon=true,weapon="YuuBlade"})
storyBoss(houjie,"061_GuWanYue","GuWanYue","061_GuWanYue","女妖骨婉约",arena(-253325,100875,-3588),
    "pz.击杀.骨婉约",{item="TU_05001",combinedItem="TU_0701"})
storyBoss(houjie,nil,"LionDancer_P2","LionDancer_P2","舞狮尊主：烈焰",arena(-271958,45732,-3550),
    "pz.舞狮.结算完成",{first=actorPath(nil,"LionDancer"),priorForm="LionDancer"})
storyBoss(ascent,nil,"MobMan_Elite","MobMan_Elite","癫狂暴徒铁杀",arena(-68861,-44564,14882),
    "ddsd.击杀.精英暴徒",{family="016_MobManElite"})
storyBoss(ascent,"028_YanYan","YanYan_Club","YanYan_Club","疯婆子奎艳艳",arena(-57271,-76973,23353),
    "ddsd.击杀.精英暴徒2",{family="028_YanYan",item="K_10001"})
storyBoss(ascent,nil,"JadeMaskMan","014_JadeMaskMan","玉面郎君",arena(-60718,-97497,28964),
    "ddsd.玉面.退场",{weapon="JadeDualChakram",normalWeapon=true})
storyBoss(ximeng,"YingMei","YingMei_RedShadowBoneBlade","YingMei_RedShadowBoneBlade","赤影骨刃：囚锋",
    arena(-214687,78085,7282),"XMSZ.灵堂.击杀赤影骨刃",{family="YingMei",accessory="AC_EvadePhantom"})
storyBoss(ximeng,"YuDing_00","FemaleVessel_YuDing","YuDing_00","十二号.偃月刀偶“玉鼎”",arena(-189592,91080,3866),
    "pz.击杀.戏票怪物",{weapon="RenOuYanYueDao",normalWeapon=true})
storyBoss(ximeng,"050_LeiDang_P2","LeiDang_P2","050_LeiDang_P2","雷当：独臂虎",arena(-203022,85013,5323),
    "qsd.Boss战.结束",{first=actorPath("047_LeiDang","LeiDang"),
        priorForm="047_LeiDang",firstHealthLock=nativeHealthLock,weapon="TigerCannon"})
storyBoss(duanhun,nil,"PowerMan_P2","PowerMan_P2","力者：石破天惊之态",arena(-193824,-96391,33206),
    "dhy.Seq116处决力者.播放结束",{first=actorPath(nil,"PowerMan"),family="015_PowerMan",weapon="Jigsaw",normalWeapon=true})
local dreamArena=arena(-193400,-112700,62100)
local dreamNext={{class="BP_Monster_MengHua_C",spawner="BP_AISpawner_C_UAID_E89C25A754345F6102_1484609467"}}
-- The ruined-world branch goes straight from Meng Hua's death to the final
-- movie. The other branches award the fan and material before continuing.
storyBoss(duanhun,"077_LengTu","LengTu","077_LengTu","梦差：冷荼",dreamArena,"dhs.击杀.梦华",
    {nextOpponent=dreamNext,weapon="FangHuaXieShan",normalWeapon=true,item="TU_14001",itemlessEndingTag="dhy.结局.影境覆灭"})
storyBoss(duanhun,"078_MengHua","MengHua","078_MengHua","救苦救难梦华圣母娘娘",dreamArena,"dhs.击杀.梦华",
    {weapon="FangHuaXieShan",normalWeapon=true,item="TU_14001",itemlessEndingTag="dhy.结局.影境覆灭",
        phaseGuardLock="/PBZCombatAsset/ActorData/Mobs/078_MengHua/GameplayEffects/GE_MengHua_XuKong_LockHealth.GE_MengHua_XuKong_LockHealth_C"})
local roof=arena(-193036,-118717,4499905)
-- On the silver route the native kill starts the ending. Waiting for its
-- credits can miss the snapshot PBZ has already taken for the ending save.
local silverEnding=storyBoss(duanhun,"054_ZuoShang","ZuoShang_Ending","ZuoShang_Ending","组织冥主：左殇（银发）",
    roof,"dhs.击杀.左殇义体",{family="054_ZuoShang",routeTag="dhy.结局.真龙之躯",upgradedForm="076_ZuoShang_P2"})
storyBoss(duanhun,"076_ZuoShang_P2","ZuoShang_P2","076_ZuoShang_P2","龙体左殇",roof,
    "dhs.字幕.出现3",{first=silverEnding.final,priorForm=silverEnding.species,singleStageEnding=silverEnding,
        dragonRouteTag="dhy.结局.龙魔决战完美"})
local storyByKey = {
    [moyuan.key]=moyuan, [scavenger.key]=scavenger, [chilian.key]=chilian,
    [biyuan.key]=biyuan, [bihai.key]=bihai, [yuzan.key]=yuzan,
    [danghui.key]=danghui,
}
local byClass = {
    [iron.final]=iron, [hook.first]=hook, [hook.final]=hook, [axe.final]=axe, [bride.final]=bride,
    [changhong.first]=changhong, [changhong.final]=changhong, [cangang.final]=cangang, [moyuan.final]=moyuan,
    [scavenger.final]=scavenger,
    [chilian.first]=chilian, [chilian.final]=chilian,
    [zhuobi.final]=zhuobi,
    [biyuan.final]=biyuan, [bihai.final]=bihai, [yuzan.final]=yuzan,
    [danghui.final]=danghui,
}
for _, def in ipairs(regionalBosses) do
    storyByKey[def.key], byClass[def.final] = def, def
    if def.first then byClass[def.first] = def end
end
local Rewards = {}
function Rewards.canRecruit(def)
    return def ~= nil and def.map ~= prologue
end

function Rewards.usesCarriageCombat(worldName, className)
    return worldName:find(prologue, 1, true) ~= nil and className:match("^BP_Monster_.*HorseCartCombat") ~= nil
end
local dreamSummons = {
    Scavenger_LengTu="P1_Scavenger",
    GuiChai_Cyan_ShuangYue_LengTu="P2_GuiChai", GuiChai_Yellow_MoDao_LengTu="P2_GuiChai",
    YuBi_LengTu="P3_Vessels", FemaleVessel_YuDing_LengTu="P3_Vessels",
    FemaleDoll_Golden_LengTu="P4_FemaleDolls", FemaleDoll_TieChiSan_LengTu="P4_FemaleDolls",
}

function Rewards.dreamSummoner(worldName,actor)
    if not worldName:find(duanhun,1,true) then return end
    local form=actor:GetClass():GetFName():ToString():match("^BP_Monster_(.+)_C$")
    local function original(owner)
        return owner and owner:IsValid() and owner:GetClass():GetFName():ToString()=="BP_Monster_LengTu_C"
            and owner:GetWorld():GetAddress()==actor:GetWorld():GetAddress()
            and Rewards.identify(worldName,actorPath("077_LengTu","LengTu"),owner:K2_GetActorLocation())
    end
    if form=="LengTu" and original(actor) then return actor end
    local passive=dreamSummons[form]
    if not passive then return end
    for _,ability in ipairs(FindAllOf("GA_LengTu_SummonPassive_"..passive.."_C") or {}) do
        if ability:IsValid() then
            local owner=ability:GetAvatarActorFromActorInfo()
            if original(owner) then
                local matched=false
                ability.SpawnedSummonInstances:ForEach(function(_,instance)
                    local pawn=instance:get().Pawn
                    if pawn and pawn:IsValid() and pawn:GetAddress()==actor:GetAddress() then matched=true end
                end)
                if matched then return owner end
            end
        end
    end
end

-- The fourth pair uses the caster's bar. The opposing summons supplied by
-- the lake quest fight on the player's side and never enter this collection.
function Rewards.eachDreamDoll(owner,visit)
    for _,ability in ipairs(FindAllOf("GA_LengTu_SummonPassive_P4_FemaleDolls_C") or {}) do
        if ability:IsValid() then
            local caster=ability:GetAvatarActorFromActorInfo()
            if caster and caster:IsValid() and caster:GetAddress()==owner:GetAddress() then
                ability.SpawnedSummonInstances:ForEach(function(_,entry)
                    local instance=entry:get()
                    local pawn=instance.Pawn
                    if not instance.bPawnPending and pawn and pawn:IsValid() and not pawn.bHidden
                        and pawn:GetWorld():GetAddress()==owner:GetWorld():GetAddress() then
                        local form=pawn:GetClass():GetFName():ToString():match("^BP_Monster_(.+)_C$")
                        if dreamSummons[form]=="P4_FemaleDolls" then visit(pawn) end
                    end
                end)
            end
        end
    end
end
function Rewards.branchGroup(def, stage, pack, name)
    if def and def.branchWeapon and stage=="final" and pack and pack:IsEquipWeaponsByID(true,name)
        and pack:IsWeaponSnapSouled(name,true) then return def.nextGroup end
end

function Rewards.branchHealthFloor(def,stage,hp,damage,maximum)
    if not def or not def.branchHealthFraction or stage~="final" then return end
    local threshold=maximum*def.branchHealthFraction
    if hp>=threshold and hp-damage<=threshold then return threshold end
end
function Rewards.hasStoryCheckpoint(def)
    return Rewards.canRecruit(def) and storyByKey[def.key] == def
end
local function checkpoints(save)
    if type(save.pendingBossRewards)=="table" then return save.pendingBossRewards end
    if type(save.pendingBossReward)=="table" then return {save.pendingBossReward} end
    return {}
end

local function storeCheckpoints(save, rows)
    save.pendingBossReward=nil
    save.pendingBossRewards=#rows>0 and rows or nil
end

-- Old development saves could queue a prologue reward before the carriage ride.
function Rewards.discardPrologueCheckpoints(save)
    local rows = checkpoints(save)
    local count = #rows
    for i = count, 1, -1 do
        local def = type(rows[i]) == "table" and storyByKey[rows[i].key]
        if def and not Rewards.canRecruit(def) then table.remove(rows, i) end
    end
    if #rows == count then return false end
    storeCheckpoints(save, rows)
    return true
end

function Rewards.rememberStoryFight(save, def, kills)
    if not Rewards.hasStoryCheckpoint(def) or type(kills) ~= "number" or kills < 0 or kills % 1 ~= 0
        or save.monsters[def.species] or (def.upgradedForm and save.monsters[def.upgradedForm]) then return false end
    local rows=checkpoints(save)
    for i,row in ipairs(rows) do
        if type(row)=="table" and row.key==def.key then
            -- Repeated health bars can arrive after the native journal advanced.
            if type(row.kills)=="number" and row.kills>=0 and row.kills%1==0 and row.kills<=kills then return false end
            rows[i]={key=def.key,kills=kills}
            storeCheckpoints(save,rows)
            return true
        end
    end
    rows[#rows+1]={key=def.key,kills=kills}
    storeCheckpoints(save,rows)
    return true
end

function Rewards.pendingStoryFight(save, start)
    local rows=checkpoints(save)
    for i=start or 1,#rows do
        local row=rows[i]
        if type(row)=="table" and type(row.kills)=="number" and row.kills>=0 and row.kills%1==0 and Rewards.canRecruit(storyByKey[row.key]) then
            return storyByKey[row.key],row.kills,i<#rows and i+1 or nil
        end
    end
end

function Rewards.recruit(save, def, name, roster, catalogue)
    if not Rewards.canRecruit(def) then return false, "not_recruitable" end
    local class = def.codexClass or def.final:match("([^.]+)$")
    local prior = def.priorForm
    local previous = prior and save.monsters[prior]
    if previous then
        local previousClass = roster.codexClass(catalogue[prior],previous.class,previous.name)
        local encounter = previousClass and storyByKey[previousClass:gsub("_C$","")]
        if encounter and encounter.family == prior and encounter.species ~= def.species then prior = nil end
    end
    local legacy = def.family and save.monsters[def.family]
    if legacy and roster.codexClass(catalogue[def.family],legacy.class,legacy.name) == class then prior = def.family end
    local changed, status = false, "already_captured"
    if not (def.upgradedForm and save.monsters[def.upgradedForm]) then
        changed, status = roster.captureBoss(save, {speciesId=def.species, priorForm=prior,
            name=def.name or name, assetPath=catalogue[def.species].displayAsset or "",
            class=class, defeated=true, isBoss=true, finalPhase=true}, catalogue)
    end
    if changed or status=="already_captured" then
        local rows=checkpoints(save)
        for i,row in ipairs(rows) do
            if type(row)=="table" and row.key==def.key then
                table.remove(rows,i)
                storeCheckpoints(save,rows)
                return true,status
            end
        end
    end
    return changed, status
end

local goldMask = "/PBZCombatAsset/ActorData/Mobs/067_MoTian/BP_Monster_MoTian_LongZhu_04.BP_Monster_MoTian_LongZhu_04_C"
function Rewards.nativeHitAmount(classPath, amount)
    -- GE_MoYuan_LongZhu_04_DamageFilter scales true damage on the recipient,
    -- after the original calculator predicts the hit on the attacker's side.
    if classPath == goldMask then return amount / 0.3 end
    return amount
end

function Rewards.finishingHitAmount(classPath, health)
    return Rewards.nativeHitAmount(classPath, health + math.max(1, health * 0.0001))
end

function Rewards.duelHit(classPath, def, stage, hp, damage, nativeHP, floor, maxHp)
    if damage==0 then return "round",0,0 end
    local first = stage == "first"
    if def and def.finishFraction and stage=="final" and classPath==def.final and floor>0 and maxHp
        and damage>0 and hp-damage<maxHp*def.finishFraction then
        local remaining=math.max(floor,hp-damage)
        local amount=math.min(damage,nativeHP-math.max(0,hp-damage))
        return "native_finish_window", math.max(0,hp-math.ceil(remaining)), amount, floor
    end
    local finisher = def and not first and (def.finalHealthLock or def.execution or def.retryAtOneHp)
    if floor > 0 and floor <= nativeHP and not finisher and hp-damage <= math.ceil(floor) then
        return "phase", math.max(0,hp-math.ceil(floor)), Rewards.nativeHitAmount(classPath, nativeHP-floor+.01), floor
    end
    if damage >= hp then
        if first then return "phase", hp, Rewards.finishingHitAmount(classPath,nativeHP) end
        return "final", hp
    end
    -- The HUD rounds fractional native HP upwards. Apply only the difference
    -- from the requested landing point so rounding cannot accumulate.
    local delta = math.max(0,nativeHP-(hp-damage))
    return "round", damage, Rewards.nativeHitAmount(classPath,delta)
end

function Rewards.hasFinalWeapon(backpack, def)
    return backpack:HasWeapon(FName(def.weapon), def.normalWeapon == true)
end
function Rewards.codexSpecies(path)
    local def = byClass[path]
    return def and def.species
end

-- The native arena unlocks its fog doors and reward after this group clears.
-- Resolve the two arena classes against the original boss's group before its death.
function Rewards.companions(def, boss)
    if not def or not def.groupMembers then return {} end
    local resolver=StaticFindObject("/Script/SGameAI.Default__MobGroup")
    local group=resolver:ResolveMobGroupForActor(boss)
    assert(group and group:IsValid(),"original encounter group unavailable")
    local companions={}
    local worldId,groupId=boss:GetWorld():GetAddress(),group:GetAddress()
    for class in pairs(def.groupMembers) do
        for _,pawn in ipairs(FindAllOf(class) or {}) do
            local world=pawn:IsValid() and pawn:GetWorld()
            if world and world:IsValid() and world:GetAddress()==worldId and pawn:GetClass():GetFName():ToString()==class then
                local memberGroup=resolver:ResolveMobGroupForActor(pawn)
                if memberGroup and memberGroup:IsValid() and memberGroup:GetAddress()==groupId then
                    companions[#companions+1]=pawn
                end
            end
        end
    end
    return companions
end
function Rewards.confirmed(ownedBefore, killsBefore, ownedNow, killsNow)
    if ownedNow ~= true or type(killsNow) ~= "number" then return false end
    if type(killsBefore) == "number" then return killsNow > killsBefore end
    return ownedBefore == false and killsNow > 0
end
-- Consume the original actor's outstanding hit before calling the game again.
function Rewards.takeFinisherRetry(receipt, def, phase, name, address, hp)
    local target = receipt.oneHpTarget
    receipt.oneHpTarget = nil
    return target ~= nil and def == receipt.def and def.retryAtOneHp == true and phase == "final"
        and hp == 1 and target.name == name and target.address == address
end
function Rewards.executionAfterPursuit(duel, worldId, actorId, name, classPath)
    local def = duel and duel.def
    if def and def.execution and def.arena and duel.executionSpots and duel.nativeStage == "final" and def.final == classPath
        and duel.worldId == worldId and duel.bossAddress == actorId and duel.bossId == name then
        return def, "final", true
    end
end

function Rewards.identify(worldName, classPath, position, hasTag)
    local def = byClass[classPath]
    -- Hansui also has a separate fight in Pangzhen. The red-house appearance
    -- shares the Scavenger encounter and its party until the host returns.
    if classPath==scavenger.interlude and worldName and worldName:find(scavenger.map,1,true) then def=scavenger end
    if not def then return end
    local arena = classPath == def.first and def.firstArena or def.arena
    if def.arenas then
        arena = def.arenas[worldName:match("(/[^.]+)%.")]
        if not arena then return end
    elseif not worldName:find(def.map,1,true) then return end
    if arena then
        local dx,dy=position.X-arena.x,position.Y-arena.y
        if dx*dx+dy*dy > (arena.radius or 6000)^2 or math.abs(position.Z-arena.z)>(arena.height or 1800) then return end
    end
    if classPath==def.first and def.singleStageEnding and hasTag and hasTag(def.singleStageEnding.routeTag)
        and hasTag(def.dragonRouteTag)==false then
        return def.singleStageEnding, "final"
    end
    return def, (classPath == def.first or classPath == def.interlude) and "first" or "final"
end
return Rewards

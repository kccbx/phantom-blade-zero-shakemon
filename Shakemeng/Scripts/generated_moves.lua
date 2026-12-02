-- 由 tools/gen_moves.py 从游戏解包档案生成，请勿手改。
-- 数据来源：4,422 条能力的 AI 池引用、BulletData 判定与伤害倍率。
-- 倍率是资源原值，不是最终伤害；最终伤害还需乘怪物攻击力与等级曲线。
return {
  ["001_ArrowMan"] = {
    name = "猎人",
    actors = { "BP_Monster_ArrowMan_Sword_C" },
    capsules = {
      ["BP_Monster_ArrowMan_Sword_C"] = {radius=45, height=120},
    },
    codexIcons = {
      ["BP_Monster_ArrowMan_Sword_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_ArrowMan_Sword_w.T_BP_Monster_ArrowMan_Sword_w",
    },
    remnantClasses = {
      ["/PBZCombatAsset/ActorData/Mobs/001_ArrowMan/BP_Monster_ArrowMan_Sword.BP_Monster_ArrowMan_Sword_C"] = "猎人",
    },
    trainerRegions = {
      ["BP_Monster_ArrowMan_Sword_C"] = "DengDingShanDao",
    },
    hpBase = 1700,
    qiBase = 1100.0,
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 1000.0,
    displayAsset = "/HuaShira/Characters/Monster/ArrowMan/ArrowMan_Hunter.ArrowMan_Hunter",
    idlePose = "/HuaShira/Characters/Monster/ArrowMan/Animation/ArrowMan_Normal/ArrowMan_Normal_Battle_Idle.ArrowMan_Normal_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/Monster/ArrowMan/Weapon/ArrowMan_Sword.ArrowMan_Sword", parent="body", socket="weapon_r_Socket" },
        { name="ArrowMan_Bow_Back_Socket", asset="/HuaShira/Characters/Monster/ArrowMan/Weapon/ArrowMan_Bow.ArrowMan_Bow", parent="body", socket="ArrowMan_Bow_Back_Socket", scale3D={ X=1.2, Y=1.2, Z=1.2 } },
      },
    },
    moves = {
      { name = "换边", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 3.63, impactSeconds = 0.944, pose = {asset="/HuaShira/Characters/Monster/ArrowMan/Animation/ArrowMan_DuYan/ArrowMan_DuYan_SpecialAttack_03_B.ArrowMan_DuYan_SpecialAttack_03_B", start=0.664, impact=0.944, finish=1.204}, shieldImpact = "contact", hitWindows = {0.9443,1.1541} },
      { name = "2连", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 3.53, impactSeconds = 0.842, pose = {asset="/HuaShira/Characters/Monster/ArrowMan/Animation/ArrowMan_DuYan/ArrowMan_Hunter/ArrowMan_Hunter_SpecialAttack_01.ArrowMan_Hunter_SpecialAttack_01", start=0.562, impact=0.842, finish=1.102}, shieldImpact = "contact", hitWindows = {0.8422,0.9932,1.1277,1.2787} },
      { name = "2连击", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 3.97, impactSeconds = 0.757, pose = {asset="/HuaShira/Characters/Monster/ArrowMan/Animation/ArrowMan_DuYan/ArrowMan_DuYan_HeavyAttack.ArrowMan_DuYan_HeavyAttack", start=0.477, impact=0.757, finish=1.017}, shieldImpact = "contact", hitWindows = {0.7567,0.8622,1.4472,1.5527} },
      { name = "戳后跳", kind = "special", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0.4, duration = 3.7, impactSeconds = 0.793, pose = {asset="/HuaShira/Characters/Monster/ArrowMan/Animation/ArrowMan_DuYan/ArrowMan_DuYan_Skill_02.ArrowMan_DuYan_Skill_02", start=0.513, impact=0.793, finish=1.053}, shieldImpact = "contact", hitWindows = {0.7929,0.9501} },
    },
  },
  ["003_MaleThug"] = {
    name = "腐坏暴徒 / 大盾暴徒 / 黄袍暴徒 / 荆棘暴徒 / 长枪暴徒 / 暴徒 / 刀盾暴徒 / 腐坏纵火狂 / 投掷暴徒 / 双斧暴徒",
    actors = { "BP_Monster_MaleThug_Axe_Corrupted_C", "BP_Monster_MaleThug_Base_C", "BP_Monster_MaleThug_BigShield_C", "BP_Monster_MaleThug_Club_Yellow_C", "BP_Monster_MaleThug_Club_Yellow_Shield_C", "BP_Monster_MaleThug_Club_Yellow_Shield_Teaching_C", "BP_Monster_MaleThug_Spear_Blue_C", "BP_Monster_MaleThug_Sword_Blue_C", "BP_Monster_MaleThug_Sword_Blue_Shield_C", "BP_Monster_MaleThug_Throw_Molotov_Corrupted_C", "BP_Monster_MaleThug_Throw_Rock_Blue_C", "BP_Monster_MaleThug_TwinAxe_C" },
    shields = {
      ["BP_Monster_MaleThug_BigShield_C"] = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/MaleThug_Shield/Hit/MaleThug_Shield_Hit_03.MaleThug_Shield_Hit_03", start=0, counter=0, durability=1.5, passiveClass="GA_MaleThug_BigShield_Passive_C", shieldAsset="/HuaShira/Characters/Monster/MaleThug/Weapon/Mesh/Weapon_Shield/MaleThug_Weapon_Shield.MaleThug_Weapon_Shield"},
      ["BP_Monster_MaleThug_Club_Yellow_Shield_C"] = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/MaleThug_JingJi/MaleThug_JingJi_DefenceNormal_A.MaleThug_JingJi_DefenceNormal_A", start=0, counter=0.15, durability=0.3, passiveClass="GA_MaleThug_ClubShield_Passive_C", shieldAsset="/HuaShira/Characters/EliteMonster/JingYe/Weapon/JingYe_Shield.JingYe_Shield"},
      ["BP_Monster_MaleThug_Club_Yellow_Shield_Teaching_C"] = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/MaleThug_JingJi/MaleThug_JingJi_DefenceNormal_A.MaleThug_JingJi_DefenceNormal_A", start=0, counter=0.15, durability=0.3, passiveClass="GA_MaleThug_ClubShield_Passive_C", shieldAsset="/HuaShira/Characters/EliteMonster/JingYe/Weapon/JingYe_Shield.JingYe_Shield"},
      ["BP_Monster_MaleThug_Sword_Blue_Shield_C"] = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/MaleThug_JingJi/MaleThug_JingJi_DefenceNormal_A.MaleThug_JingJi_DefenceNormal_A", start=0, counter=0, durability=0.5, passiveClass="GA_MaleThug_SwordShield_Passive_C", shieldAsset="/HuaShira/Weapon/Monster/Bandits/Bandits_Shield.Bandits_Shield"},
    },
    capsules = {
      ["BP_Monster_MaleThug_Axe_Corrupted_C"] = {radius=50, height=96},
      ["BP_Monster_MaleThug_Base_C"] = {radius=50, height=96},
      ["BP_Monster_MaleThug_BigShield_C"] = {radius=50, height=96},
      ["BP_Monster_MaleThug_Club_Yellow_C"] = {radius=50, height=96},
      ["BP_Monster_MaleThug_Club_Yellow_Shield_C"] = {radius=50, height=96},
      ["BP_Monster_MaleThug_Club_Yellow_Shield_Teaching_C"] = {radius=50, height=96},
      ["BP_Monster_MaleThug_Spear_Blue_C"] = {radius=50, height=96},
      ["BP_Monster_MaleThug_Sword_Blue_C"] = {radius=50, height=96},
      ["BP_Monster_MaleThug_Sword_Blue_Shield_C"] = {radius=50, height=96},
      ["BP_Monster_MaleThug_Throw_Molotov_Corrupted_C"] = {radius=50, height=96},
      ["BP_Monster_MaleThug_Throw_Rock_Blue_C"] = {radius=50, height=96},
      ["BP_Monster_MaleThug_TwinAxe_C"] = {radius=60, height=115.2},
    },
    armorWear = {
      ["BP_Monster_MaleThug_Axe_Corrupted_C"] = {contact=3},
      ["BP_Monster_MaleThug_Base_C"] = {contact=0.3},
      ["BP_Monster_MaleThug_BigShield_C"] = {contact=0.3},
      ["BP_Monster_MaleThug_Club_Yellow_C"] = {contact=3},
      ["BP_Monster_MaleThug_Club_Yellow_Shield_C"] = {contact=3},
      ["BP_Monster_MaleThug_Club_Yellow_Shield_Teaching_C"] = {contact=3},
      ["BP_Monster_MaleThug_Spear_Blue_C"] = {contact=0.3},
      ["BP_Monster_MaleThug_Sword_Blue_C"] = {contact=0.3},
      ["BP_Monster_MaleThug_Sword_Blue_Shield_C"] = {contact=0.3},
      ["BP_Monster_MaleThug_Throw_Molotov_Corrupted_C"] = {contact=0.3},
      ["BP_Monster_MaleThug_Throw_Rock_Blue_C"] = {contact=0.3},
      ["BP_Monster_MaleThug_TwinAxe_C"] = {contact=0.3},
    },
    frostResistances = {
      ["BP_Monster_MaleThug_Axe_Corrupted_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_MaleThug_Base_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_MaleThug_BigShield_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_MaleThug_Club_Yellow_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_MaleThug_Club_Yellow_Shield_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_MaleThug_Club_Yellow_Shield_Teaching_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_MaleThug_Spear_Blue_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_MaleThug_Sword_Blue_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_MaleThug_Sword_Blue_Shield_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_MaleThug_Throw_Molotov_Corrupted_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_MaleThug_Throw_Rock_Blue_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_MaleThug_TwinAxe_C"] = {ice=-0.16, duration=-0.16},
    },
    poisonResistances = {
      ["BP_Monster_MaleThug_Axe_Corrupted_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_MaleThug_Base_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_MaleThug_BigShield_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_MaleThug_Club_Yellow_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_MaleThug_Club_Yellow_Shield_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_MaleThug_Club_Yellow_Shield_Teaching_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_MaleThug_Spear_Blue_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_MaleThug_Sword_Blue_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_MaleThug_Sword_Blue_Shield_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_MaleThug_Throw_Molotov_Corrupted_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_MaleThug_Throw_Rock_Blue_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_MaleThug_TwinAxe_C"] = {damage=-0.16, buildup=-0.16},
    },
    codexNames = {
      ["BP_Monster_MaleThug_Axe_Corrupted_C"] = "腐坏暴徒",
      ["BP_Monster_MaleThug_BigShield_C"] = "大盾暴徒",
      ["BP_Monster_MaleThug_Club_Yellow_C"] = "黄袍暴徒",
      ["BP_Monster_MaleThug_Club_Yellow_Shield_C"] = "荆棘暴徒",
      ["BP_Monster_MaleThug_Spear_Blue_C"] = "长枪暴徒",
      ["BP_Monster_MaleThug_Sword_Blue_C"] = "暴徒",
      ["BP_Monster_MaleThug_Sword_Blue_Shield_C"] = "刀盾暴徒",
      ["BP_Monster_MaleThug_Throw_Molotov_Corrupted_C"] = "腐坏纵火狂",
      ["BP_Monster_MaleThug_Throw_Rock_Blue_C"] = "投掷暴徒",
      ["BP_Monster_MaleThug_TwinAxe_C"] = "双斧暴徒",
    },
    codexIcons = {
      ["BP_Monster_MaleThug_Axe_Corrupted_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_MaleThug_Axe_Corrupted_w.T_BP_Monster_MaleThug_Axe_Corrupted_w",
      ["BP_Monster_MaleThug_BigShield_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_MaleThug_BigShield_w.T_BP_Monster_MaleThug_BigShield_w",
      ["BP_Monster_MaleThug_Club_Yellow_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_MaleThug_Club_Yellow_w.T_BP_Monster_MaleThug_Club_Yellow_w",
      ["BP_Monster_MaleThug_Club_Yellow_Shield_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_MaleThug_Club_Yellow_Shield_w.T_BP_Monster_MaleThug_Club_Yellow_Shield_w",
      ["BP_Monster_MaleThug_Spear_Blue_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_MaleThug_Spear_Blue_w.T_BP_Monster_MaleThug_Spear_Blue_w",
      ["BP_Monster_MaleThug_Sword_Blue_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_MaleThug_Sword_Blue_w.T_BP_Monster_MaleThug_Sword_Blue_w",
      ["BP_Monster_MaleThug_Sword_Blue_Shield_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_MaleThug_Sword_Blue_Shield_w.T_BP_Monster_MaleThug_Sword_Blue_Shield_w",
      ["BP_Monster_MaleThug_Throw_Molotov_Corrupted_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_MaleThug_Throw_Molotov_Corrupted_w.T_BP_Monster_MaleThug_Throw_Molotov_Corrupted_w",
      ["BP_Monster_MaleThug_Throw_Rock_Blue_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_MaleThug_Throw_Rock_Blue_w.T_BP_Monster_MaleThug_Throw_Rock_Blue_w",
      ["BP_Monster_MaleThug_TwinAxe_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_MaleThug_TwinAxe_w.T_BP_Monster_MaleThug_TwinAxe_w",
    },
    remnantClasses = {
      ["/PBZCombatAsset/ActorData/Mobs/003_MaleThug/BP_Monster_MaleThug_Axe_Corrupted.BP_Monster_MaleThug_Axe_Corrupted_C"] = "腐坏暴徒",
      ["/PBZCombatAsset/ActorData/Mobs/003_MaleThug/BP_Monster_MaleThug_BigShield.BP_Monster_MaleThug_BigShield_C"] = "大盾暴徒",
      ["/PBZCombatAsset/ActorData/Mobs/003_MaleThug/BP_Monster_MaleThug_Club_Yellow.BP_Monster_MaleThug_Club_Yellow_C"] = "黄袍暴徒",
      ["/PBZCombatAsset/ActorData/Mobs/003_MaleThug/BP_Monster_MaleThug_Club_Yellow_Shield.BP_Monster_MaleThug_Club_Yellow_Shield_C"] = "荆棘暴徒",
      ["/PBZCombatAsset/ActorData/Mobs/003_MaleThug/BP_Monster_MaleThug_Spear_Blue.BP_Monster_MaleThug_Spear_Blue_C"] = "长枪暴徒",
      ["/PBZCombatAsset/ActorData/Mobs/003_MaleThug/BP_Monster_MaleThug_Sword_Blue.BP_Monster_MaleThug_Sword_Blue_C"] = "暴徒",
      ["/PBZCombatAsset/ActorData/Mobs/003_MaleThug/BP_Monster_MaleThug_Sword_Blue_Shield.BP_Monster_MaleThug_Sword_Blue_Shield_C"] = "刀盾暴徒",
      ["/PBZCombatAsset/ActorData/Mobs/003_MaleThug/BP_Monster_MaleThug_Throw_Molotov_Corrupted.BP_Monster_MaleThug_Throw_Molotov_Corrupted_C"] = "腐坏纵火狂",
      ["/PBZCombatAsset/ActorData/Mobs/003_MaleThug/BP_Monster_MaleThug_Throw_Rock_Blue.BP_Monster_MaleThug_Throw_Rock_Blue_C"] = "投掷暴徒",
      ["/PBZCombatAsset/ActorData/Mobs/003_MaleThug/BP_Monster_MaleThug_TwinAxe.BP_Monster_MaleThug_TwinAxe_C"] = "双斧暴徒",
    },
    trainerRegions = {
      ["BP_Monster_MaleThug_Axe_Corrupted_C"] = "FuJiZhiLin",
      ["BP_Monster_MaleThug_BigShield_C"] = "XiGu",
      ["BP_Monster_MaleThug_Club_Yellow_C"] = "XiGu",
      ["BP_Monster_MaleThug_Club_Yellow_Shield_C"] = "XiGu",
      ["BP_Monster_MaleThug_Spear_Blue_C"] = "XiGu",
      ["BP_Monster_MaleThug_Sword_Blue_C"] = "XiGu",
      ["BP_Monster_MaleThug_Sword_Blue_Shield_C"] = "XiGu",
      ["BP_Monster_MaleThug_Throw_Molotov_Corrupted_C"] = "FuJiZhiLin",
      ["BP_Monster_MaleThug_Throw_Rock_Blue_C"] = "XiGu",
      ["BP_Monster_MaleThug_TwinAxe_C"] = "XiGu",
    },
    hpBase = 1100,
    variantHp = {
      ["BP_Monster_MaleThug_Base_C"] = 500.0,
      ["BP_Monster_MaleThug_BigShield_C"] = 500.0,
      ["BP_Monster_MaleThug_Club_Yellow_C"] = 1700.0,
      ["BP_Monster_MaleThug_Club_Yellow_Shield_C"] = 1700.0,
      ["BP_Monster_MaleThug_Spear_Blue_C"] = 500.0,
      ["BP_Monster_MaleThug_Sword_Blue_C"] = 500.0,
      ["BP_Monster_MaleThug_Sword_Blue_Shield_C"] = 500.0,
      ["BP_Monster_MaleThug_Throw_Molotov_Corrupted_C"] = 500.0,
      ["BP_Monster_MaleThug_Throw_Rock_Blue_C"] = 500.0,
      ["BP_Monster_MaleThug_TwinAxe_C"] = 1360.0,
    },
    qiBase = 800.0,
    variantQi = {
      ["BP_Monster_MaleThug_Base_C"] = 500.0,
      ["BP_Monster_MaleThug_BigShield_C"] = 500.0,
      ["BP_Monster_MaleThug_Club_Yellow_C"] = 1100.0,
      ["BP_Monster_MaleThug_Club_Yellow_Shield_C"] = 1100.0,
      ["BP_Monster_MaleThug_Club_Yellow_Shield_Teaching_C"] = 1100.0,
      ["BP_Monster_MaleThug_Spear_Blue_C"] = 500.0,
      ["BP_Monster_MaleThug_Sword_Blue_C"] = 500.0,
      ["BP_Monster_MaleThug_Sword_Blue_Shield_C"] = 500.0,
      ["BP_Monster_MaleThug_Throw_Molotov_Corrupted_C"] = 400.0,
      ["BP_Monster_MaleThug_Throw_Rock_Blue_C"] = 400.0,
      ["BP_Monster_MaleThug_TwinAxe_C"] = 1100.0,
    },
    pressureBase = 100.0,
    attackBase = 100.0,
    variantAttack = {
      ["BP_Monster_MaleThug_Club_Yellow_Shield_Teaching_C"] = 80.0,
    },
    inflictionBase = 1000.0,
    variantInfliction = {
      ["BP_Monster_MaleThug_TwinAxe_C"] = 0,
    },
    displayAsset = "/HuaShira/Characters/Monster/MaleThug/MaleThug.MaleThug",
    idlePose = "/HuaShira/Characters/Monster/MaleThug/Animation/Locomotion/Knife/MaleThug_Battle_Idle.MaleThug_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r_Socket", asset="/HuaShira/Weapon/Monster/Axe/MaleThug_Weapon_Axe.MaleThug_Weapon_Axe", parent="body", socket="weapon_r_Socket" },
      },
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/Monster/MaleThug/Weapon/Mesh/Weapon_Sword/MaleThug_Weapon_Knife.MaleThug_Weapon_Knife", parent="body", socket="weapon_r_Socket" },
      },
      {
        { name="weapon_l_Socket", asset="/HuaShira/Characters/Monster/MaleThug/Weapon/Mesh/Weapon_Shield/MaleThug_Weapon_Shield.MaleThug_Weapon_Shield", parent="body", socket="weapon_l_Socket" },
      },
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/Monster/MaleThug/Weapon/Mesh/Weapon_Club/MaleThug_Weapon_LangYa.MaleThug_Weapon_LangYa", parent="body", socket="weapon_r_Socket" },
      },
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/Monster/MaleThug/Weapon/Mesh/Weapon_Club/MaleThug_Weapon_LangYa.MaleThug_Weapon_LangYa", parent="body", socket="weapon_r_Socket" },
        { name="weapon_l_Socket", asset="/HuaShira/Characters/EliteMonster/JingYe/Weapon/JingYe_Shield.JingYe_Shield", parent="body", socket="weapon_l_Socket", location={ X=6, Y=7, Z=0 }, rotation={ Pitch=0, Yaw=-90, Roll=0 } },
      },
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/Monster/MaleThug/Weapon/Mesh/Weapon_Spear/MaleThug_Weapon_Spear.MaleThug_Weapon_Spear", parent="body", socket="weapon_r_Socket" },
      },
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/Monster/MaleThug/Weapon/Mesh/Weapon_Sword/MaleThug_Weapon_Knife.MaleThug_Weapon_Knife", parent="body", socket="weapon_r_Socket" },
        { name="weapon_l_Socket", asset="/HuaShira/Weapon/Monster/Bandits/Bandits_Shield.Bandits_Shield", parent="body", socket="weapon_l_Socket", rotation={ Pitch=0, Yaw=-90, Roll=0 } },
      },
      {
      },
      {
        { name="weapon_r_Socket", asset="/HuaShira/Weapon/Monster/Axe/MaleThug_Weapon_Axe.MaleThug_Weapon_Axe", parent="body", socket="weapon_r_Socket" },
        { name="weapon_l_Socket", asset="/HuaShira/Weapon/Monster/Axe/MaleThug_Weapon_Axe.MaleThug_Weapon_Axe", parent="body", socket="weapon_l_Socket" },
      },
    },
    weaponSet = 1,
    variantWeaponSet = {
      ["BP_Monster_MaleThug_Base_C"] = 2,
      ["BP_Monster_MaleThug_BigShield_C"] = 3,
      ["BP_Monster_MaleThug_Club_Yellow_C"] = 4,
      ["BP_Monster_MaleThug_Club_Yellow_Shield_C"] = 5,
      ["BP_Monster_MaleThug_Club_Yellow_Shield_Teaching_C"] = 5,
      ["BP_Monster_MaleThug_Spear_Blue_C"] = 6,
      ["BP_Monster_MaleThug_Sword_Blue_C"] = 2,
      ["BP_Monster_MaleThug_Sword_Blue_Shield_C"] = 7,
      ["BP_Monster_MaleThug_Throw_Molotov_Corrupted_C"] = 8,
      ["BP_Monster_MaleThug_Throw_Rock_Blue_C"] = 8,
      ["BP_Monster_MaleThug_TwinAxe_C"] = 9,
    },
    variants = {
      ["BP_Monster_MaleThug_Base_C"] = {
        moves = {
          { name = "刀剑 · 重攻击 · 01", kind = "normal", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0, duration = 4.0, impactSeconds = 1.679, pose = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/GA_MaleThug_Sword_HeavyAttack_01.GA_MaleThug_Sword_HeavyAttack_01", start=1.399, impact=1.679, finish=1.939}, shieldImpact = "contact", travelCm = 31.5 },
          { name = "普通攻击", kind = "normal", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0, duration = 2.48, impactSeconds = 0.695, pose = {asset="/HuaShira/Characters/Monster/MaleThug/ReAnim/MaleThug_Attack_Move_slow_L_1.MaleThug_Attack_Move_slow_L_1", start=0.415, impact=0.695, finish=0.955}, shieldImpact = "contact", travelCm = 19.55 },
          { name = "刀剑 · 轻攻击 · 02", kind = "normal", mult = 0.6, pressure = 0.6, weight = 100, costShare = 0, duration = 2.29, impactSeconds = 0.475, pose = {asset="/HuaShira/Characters/Monster/MaleThug/ReAnim/Lyra_Fix/MaleThug_Attack.MaleThug_Attack", start=0.195, impact=0.475, finish=0.720}, shieldImpact = "contact", travelCm = 14.02 },
          { name = "戳戳攻击", kind = "normal", mult = 0.6, pressure = 0.6, weight = 100, costShare = 0, duration = 4.0, impactSeconds = 1.609, pose = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/GA_MaleThug_Sword_SpecialAttack_01.GA_MaleThug_Sword_SpecialAttack_01", start=1.329, impact=1.609, finish=1.869}, shieldImpact = "contact", travelCm = 28.49 },
        },
      },
      ["BP_Monster_MaleThug_BigShield_C"] = {
        displayAsset = "/HuaShira/Characters/Monster/MaleThug/SkinParts/MaleThug/MaleThug_Body.MaleThug_Body",
        displayParts = {
          { name="SkeletalMesh", asset="/HuaShira/Characters/Monster/MaleThug/SkinParts/MaleThug/MaleThug_Cloth_00.MaleThug_Cloth_00", parent="body" },
        },
        idlePose = "/HuaShira/Characters/Monster/MaleThug/Animation/Locomotion/Knife/MaleThug_Battle_Idle.MaleThug_Battle_Idle",
        moves = {
          { name = "原地顶盾", kind = "normal", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0, duration = 2.88, impactSeconds = 0.563, pose = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/MaleThug_Shield/MaleThug_Shield_SpecialAttack_01.MaleThug_Shield_SpecialAttack_01", start=0.283, impact=0.563, finish=0.823}, shieldImpact = "contact", needsShield = true, travelCm = 13.83 },
          { name = "侧走盾下砸", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.4, duration = 5.53, impactSeconds = 2.136, pose = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/MaleThug_Shield/MaleThug_Shield_Skill_01.MaleThug_Shield_Skill_01", start=1.856, impact=2.136, finish=2.396}, shieldImpact = "contact", needsShield = true, travelCm = 215.9 },
          { name = "刀剑 · 重攻击 · 01", kind = "normal", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0, duration = 4.0, impactSeconds = 1.679, pose = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/GA_MaleThug_Sword_HeavyAttack_01.GA_MaleThug_Sword_HeavyAttack_01", start=1.399, impact=1.679, finish=1.939}, shieldImpact = "contact", needsShield = false, travelCm = 31.5 },
          { name = "普通攻击", kind = "normal", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0, duration = 2.48, impactSeconds = 0.695, pose = {asset="/HuaShira/Characters/Monster/MaleThug/ReAnim/MaleThug_Attack_Move_slow_L_1.MaleThug_Attack_Move_slow_L_1", start=0.415, impact=0.695, finish=0.955}, shieldImpact = "contact", needsShield = false, travelCm = 19.55 },
        },
      },
      ["BP_Monster_MaleThug_Club_Yellow_C"] = {
        displayAsset = "/HuaShira/Characters/Monster/MaleThug/MaleThug_HuangPi.MaleThug_HuangPi",
        displayParts = {
        },
        idlePose = "/HuaShira/Characters/Monster/MaleThug/Animation/Locomotion/Knife/MaleThug_Battle_Idle.MaleThug_Battle_Idle",
        moves = {
          { name = "普攻", kind = "normal", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0, duration = 2.97, impactSeconds = 0.734, pose = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/MaleThug_HuangPi/MaleThug_HuangPi_SpecialAttack_02.MaleThug_HuangPi_SpecialAttack_02", start=2.154, impact=2.434, finish=2.694}, shieldImpact = "contact", weaponBonus = "singleWeaponDamage", travelCm = 15.38 },
          { name = "突进技", kind = "special", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0.3, duration = 4.22, impactSeconds = 1.222, pose = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/MaleThug_HuangPi/MaleThug_HuangPi_SpecialAttack_01.MaleThug_HuangPi_SpecialAttack_01", start=1.892, impact=2.172, finish=2.432}, shieldImpact = "contact", weaponBonus = "singleWeaponDamage", travelCm = 50.05 },
          { name = "突进特攻", kind = "special", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0.4, duration = 5.47, impactSeconds = 1.597, pose = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/MaleThug_HuangPi/MaleThug_HuangPi_SpecialAttack_08.MaleThug_HuangPi_SpecialAttack_08", start=1.617, impact=1.897, finish=2.157}, shieldImpact = "contact", weaponBonus = "singleWeaponDamage", travelCm = 57.95 },
          { name = "ComboEnd2", kind = "normal", mult = 0.6, pressure = 0.6, weight = 100, costShare = 0, duration = 4.77, impactSeconds = 0.925, pose = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/MaleThug_HuangPi/MaleThug_HuangPi_SpecialAttack_03.MaleThug_HuangPi_SpecialAttack_03", start=3.745, impact=4.025, finish=4.285}, shieldImpact = "contact", weaponBonus = "singleWeaponDamage", travelCm = 13.13 },
        },
      },
      ["BP_Monster_MaleThug_Club_Yellow_Shield_C"] = {
        displayAsset = "/HuaShira/Characters/Monster/MaleThug/MaleThug_HuangPi.MaleThug_HuangPi",
        displayParts = {
        },
        idlePose = "/HuaShira/Characters/Monster/MaleThug/Animation/Locomotion/Knife/MaleThug_Battle_Idle.MaleThug_Battle_Idle",
        moves = {
          { name = "突进技-蓝眼", kind = "normal", mult = 0.8, pressure = 0.8, weight = 200, costShare = 0, duration = 4.22, impactSeconds = 1.222, pose = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/MaleThug_HuangPi/MaleThug_HuangPi_SpecialAttack_01.MaleThug_HuangPi_SpecialAttack_01", start=1.892, impact=2.172, finish=2.432}, shieldImpact = "contact", weaponBonus = "singleWeaponDamage", travelCm = 50.05 },
          { name = "盾反2-蓝眼", kind = "special", mult = 1.0, pressure = 1.0, weight = 200, costShare = 0.4, duration = 4.55, impactSeconds = 1.035, pose = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/MaleThug_JingJi/MaleThug_JingJi_Skill_02.MaleThug_JingJi_Skill_02", start=0.755, impact=1.035, finish=1.295}, shieldImpact = "contact", needsShield = true, travelCm = 17.84 },
          { name = "盾反", kind = "special", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0.5, duration = 2.63, impactSeconds = 0.52, pose = {asset="/HuaShira/Characters/Monster/Bandits/Anim/Bandits_SpecialAttack_03.Bandits_SpecialAttack_03", start=0.940, impact=1.220, finish=1.480}, shieldImpact = "contact", needsShield = true, travelCm = 11.17 },
          { name = "突进特攻", kind = "special", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0.4, duration = 5.47, impactSeconds = 1.597, pose = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/MaleThug_HuangPi/MaleThug_HuangPi_SpecialAttack_08.MaleThug_HuangPi_SpecialAttack_08", start=1.617, impact=1.897, finish=2.157}, shieldImpact = "contact", weaponBonus = "singleWeaponDamage", travelCm = 57.95 },
        },
      },
      ["BP_Monster_MaleThug_Club_Yellow_Shield_Teaching_C"] = {
        displayAsset = "/HuaShira/Characters/Monster/MaleThug/MaleThug_HuangPi.MaleThug_HuangPi",
        displayParts = {
        },
        idlePose = "/HuaShira/Characters/Monster/MaleThug/Animation/Locomotion/Knife/MaleThug_Battle_Idle.MaleThug_Battle_Idle",
        moves = {
          { name = "突进技-蓝眼", kind = "normal", mult = 0.8, pressure = 0.8, weight = 200, costShare = 0, duration = 4.22, impactSeconds = 1.222, pose = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/MaleThug_HuangPi/MaleThug_HuangPi_SpecialAttack_01.MaleThug_HuangPi_SpecialAttack_01", start=1.892, impact=2.172, finish=2.432}, shieldImpact = "contact", weaponBonus = "singleWeaponDamage", needsShield = true, travelCm = 50.05 },
          { name = "飞砸-蓝眼", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.3, duration = 5.47, impactSeconds = 1.597, pose = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/MaleThug_HuangPi/MaleThug_HuangPi_SpecialAttack_08.MaleThug_HuangPi_SpecialAttack_08", start=1.617, impact=1.897, finish=2.157}, shieldImpact = "contact", weaponBonus = "singleWeaponDamage", needsShield = true },
          { name = "盾反", kind = "special", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0.5, duration = 2.63, impactSeconds = 0.52, pose = {asset="/HuaShira/Characters/Monster/Bandits/Anim/Bandits_SpecialAttack_03.Bandits_SpecialAttack_03", start=0.940, impact=1.220, finish=1.480}, shieldImpact = "contact", needsShield = true, travelCm = 11.17 },
          { name = "突进特攻-无盾", kind = "special", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0.4, duration = 5.47, impactSeconds = 1.597, pose = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/MaleThug_HuangPi/MaleThug_HuangPi_SpecialAttack_08.MaleThug_HuangPi_SpecialAttack_08", start=1.617, impact=1.897, finish=2.157}, shieldImpact = "contact", weaponBonus = "singleWeaponDamage", needsShield = false, travelCm = 57.95 },
        },
      },
      ["BP_Monster_MaleThug_Spear_Blue_C"] = {
        displayAsset = "/HuaShira/Characters/Monster/MaleThug/SkinParts/MaleThug/MaleThug_Body.MaleThug_Body",
        displayParts = {
          { name="SkeletalMesh", asset="/HuaShira/Characters/Monster/MaleThug/SkinParts/MaleThug/MaleThug_Cloth_00.MaleThug_Cloth_00", parent="body" },
        },
        idlePose = "/HuaShira/Characters/Monster/MaleThug/Animation/Locomotion/Knife/MaleThug_Battle_Idle.MaleThug_Battle_Idle",
        moves = {
          { name = "红眼择", kind = "normal", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0, duration = 2.53, impactSeconds = 0.751, pose = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/MaleThug_Spear/MaleThug_Spear_SpecialAttack_02.MaleThug_Spear_SpecialAttack_02", start=1.771, impact=2.051, finish=2.311}, shieldImpact = "contact", travelCm = 14.34 },
          { name = "后撤戳1", kind = "special", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0.3, duration = 2.25, impactSeconds = 0.563, pose = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/MaleThug_Spear/MaleThug_Spear_SpecialAttack_01.MaleThug_Spear_SpecialAttack_01", start=0.433, impact=0.713, finish=0.973}, shieldImpact = "contact", travelCm = 14.64 },
          { name = "推开再刺", kind = "special", mult = 0.5, pressure = 0.5, weight = 100, costShare = 0.2, duration = 3.5, impactSeconds = 0.644, pose = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/MaleThug_Spear/MaleThug_Spear_SpecialAttack_02.MaleThug_Spear_SpecialAttack_02", start=0.664, impact=0.944, finish=1.204}, shieldImpact = "contact", travelCm = 13 },
          { name = "三连2", kind = "normal", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0, duration = 2.83, impactSeconds = 0.704, pose = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/MaleThug_Spear/MaleThug_Spear_SpecialAttack_03.MaleThug_Spear_SpecialAttack_03", start=3.624, impact=3.904, finish=4.164}, shieldImpact = "contact", travelCm = 15.47 },
        },
      },
      ["BP_Monster_MaleThug_Sword_Blue_C"] = {
        displayAsset = "/HuaShira/Characters/Monster/MaleThug/SkinParts/MaleThug/MaleThug_Body.MaleThug_Body",
        displayParts = {
          { name="SkeletalMesh", asset="/HuaShira/Characters/Monster/MaleThug/SkinParts/MaleThug/MaleThug_Cloth_00.MaleThug_Cloth_00", parent="body" },
        },
        idlePose = "/HuaShira/Characters/Monster/MaleThug/Animation/Locomotion/Knife/MaleThug_Battle_Idle.MaleThug_Battle_Idle",
        moves = {
          { name = "刀剑 · 重攻击 · 01", kind = "normal", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0, duration = 4.0, impactSeconds = 1.679, pose = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/GA_MaleThug_Sword_HeavyAttack_01.GA_MaleThug_Sword_HeavyAttack_01", start=1.399, impact=1.679, finish=1.939}, shieldImpact = "contact", travelCm = 31.5 },
          { name = "普通攻击", kind = "normal", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0, duration = 2.48, impactSeconds = 0.695, pose = {asset="/HuaShira/Characters/Monster/MaleThug/ReAnim/MaleThug_Attack_Move_slow_L_1.MaleThug_Attack_Move_slow_L_1", start=0.415, impact=0.695, finish=0.955}, shieldImpact = "contact", travelCm = 19.55 },
          { name = "刀剑 · 轻攻击 · 02", kind = "normal", mult = 0.6, pressure = 0.6, weight = 100, costShare = 0, duration = 2.29, impactSeconds = 0.475, pose = {asset="/HuaShira/Characters/Monster/MaleThug/ReAnim/Lyra_Fix/MaleThug_Attack.MaleThug_Attack", start=0.195, impact=0.475, finish=0.720}, shieldImpact = "contact", travelCm = 14.02 },
          { name = "戳戳攻击", kind = "normal", mult = 0.6, pressure = 0.6, weight = 100, costShare = 0, duration = 4.0, impactSeconds = 1.609, pose = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/GA_MaleThug_Sword_SpecialAttack_01.GA_MaleThug_Sword_SpecialAttack_01", start=1.329, impact=1.609, finish=1.869}, shieldImpact = "contact", travelCm = 28.49 },
        },
      },
      ["BP_Monster_MaleThug_Sword_Blue_Shield_C"] = {
        displayAsset = "/HuaShira/Characters/Monster/MaleThug/SkinParts/MaleThug/MaleThug_Body.MaleThug_Body",
        displayParts = {
          { name="SkeletalMesh", asset="/HuaShira/Characters/Monster/MaleThug/SkinParts/MaleThug/MaleThug_Cloth_00.MaleThug_Cloth_00", parent="body" },
        },
        idlePose = "/HuaShira/Characters/Monster/MaleThug/Animation/Locomotion/Knife/MaleThug_Battle_Idle.MaleThug_Battle_Idle",
        moves = {
          { name = "刀剑 · 重攻击 · 01", kind = "normal", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0, duration = 4.0, impactSeconds = 1.679, pose = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/GA_MaleThug_Sword_HeavyAttack_01.GA_MaleThug_Sword_HeavyAttack_01", start=1.399, impact=1.679, finish=1.939}, shieldImpact = "contact", travelCm = 31.5 },
          { name = "盾反", kind = "special", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0.5, duration = 2.63, impactSeconds = 0.52, pose = {asset="/HuaShira/Characters/Monster/Bandits/Anim/Bandits_SpecialAttack_03.Bandits_SpecialAttack_03", start=0.940, impact=1.220, finish=1.480}, shieldImpact = "contact", needsShield = true, travelCm = 10.41 },
          { name = "普通攻击", kind = "normal", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0, duration = 2.48, impactSeconds = 0.695, pose = {asset="/HuaShira/Characters/Monster/MaleThug/ReAnim/MaleThug_Attack_Move_slow_L_1.MaleThug_Attack_Move_slow_L_1", start=0.415, impact=0.695, finish=0.955}, shieldImpact = "contact", travelCm = 19.55 },
          { name = "刀剑 · 轻攻击 · 02", kind = "normal", mult = 0.6, pressure = 0.6, weight = 100, costShare = 0, duration = 2.29, impactSeconds = 0.475, pose = {asset="/HuaShira/Characters/Monster/MaleThug/ReAnim/Lyra_Fix/MaleThug_Attack.MaleThug_Attack", start=0.195, impact=0.475, finish=0.720}, shieldImpact = "contact", needsShield = false, travelCm = 14.02 },
        },
      },
      ["BP_Monster_MaleThug_Throw_Molotov_Corrupted_C"] = {
        displayAsset = "/HuaShira/Characters/Monster/MaleThug/SkinParts/MaleThugFuHuai/MaleThug_FuHuai_Body.MaleThug_FuHuai_Body",
        displayParts = {
          { name="CA_MaleThugFuHuai_Cloth01", asset="/HuaShira/Characters/Monster/MaleThug/SkinParts/MaleThugFuHuai/CA_MaleThug_FuHuai_Cloth01.CA_MaleThug_FuHuai_Cloth01", parent="body", cloth=true },
        },
        idlePose = "/HuaShira/Characters/Monster/MaleThug/Animation/Locomotion/Knife/MaleThug_Battle_Idle.MaleThug_Battle_Idle",
        moves = {
          { name = "投掷 · 燃烧瓶 · 技能 · 02", kind = "normal", mult = 0.0, pressure = 0.2, weight = 100, costShare = 0, duration = 3.95, impactSeconds = 0.0, pose = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/MaleThug_Throw/MaleThug_Throw_SpecialAttack_06.MaleThug_Throw_SpecialAttack_06", start=0.000, impact=0.000, finish=0.260}, chaos = 0.2, shieldImpact = "projectile", travelCm = 85.69 },
          { name = "快速投掷", kind = "special", mult = 0.0, pressure = 0.2, weight = 100, costShare = 0.4, duration = 3.53, impactSeconds = 0.329, pose = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/MaleThug_Throw/MaleThug_Throw_SpecialAttack_04.MaleThug_Throw_SpecialAttack_04", start=0.249, impact=0.529, finish=0.789}, chaos = 0.2, shieldImpact = "projectile", travelCm = 14.83 },
        },
      },
      ["BP_Monster_MaleThug_Throw_Rock_Blue_C"] = {
        displayAsset = "/HuaShira/Characters/Monster/MaleThug/SkinParts/MaleThug/MaleThug_Body.MaleThug_Body",
        displayParts = {
          { name="SkeletalMesh", asset="/HuaShira/Characters/Monster/MaleThug/SkinParts/MaleThug/MaleThug_Cloth_00.MaleThug_Cloth_00", parent="body" },
        },
        idlePose = "/HuaShira/Characters/Monster/MaleThug/Animation/Locomotion/Knife/MaleThug_Battle_Idle.MaleThug_Battle_Idle",
        moves = {
          { name = "投掷 · 技能 · 02", kind = "normal", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0, duration = 5.3, impactSeconds = 0.433, pose = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/MaleThug_Throw/MaleThug_Throw_SpecialAttack_02.MaleThug_Throw_SpecialAttack_02", start=0.153, impact=0.433, finish=0.693}, shieldImpact = "projectile", travelCm = 8.25 },
          { name = "投掷 · 技能 · 01", kind = "normal", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0, duration = 3.73, impactSeconds = 0.529, pose = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/MaleThug_Throw/MaleThug_Throw_SpecialAttack_04.MaleThug_Throw_SpecialAttack_04", start=0.249, impact=0.529, finish=0.789}, shieldImpact = "projectile", travelCm = 3.82 },
        },
      },
      ["BP_Monster_MaleThug_TwinAxe_C"] = {
        displayAsset = "/HuaShira/Characters/Monster/MaleThug/MaleThug_HuangPi.MaleThug_HuangPi",
        displayParts = {
        },
        idlePose = "/HuaShira/Characters/Monster/MaleThug/Animation/Locomotion/Knife/MaleThug_Battle_Idle.MaleThug_Battle_Idle",
        moves = {
          { name = "下劈", kind = "normal", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0, duration = 4.07, impactSeconds = 0.853, pose = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/MaleThug_DoubleAxe/MaleThug_DoubleAxe_Attack_05.MaleThug_DoubleAxe_Attack_05", start=0.573, impact=0.853, finish=1.113}, shieldImpact = "contact", weaponBonus = "dualWeaponDamage", travelCm = 22.89 },
          { name = "飞劈", kind = "special", mult = 1.2, pressure = 1.2, weight = 150, costShare = 0.4, duration = 4.57, impactSeconds = 1.753, pose = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/MaleThug_DoubleAxe/MaleThug_DoubleAxe_Attack_02.MaleThug_DoubleAxe_Attack_02", start=1.673, impact=1.953, finish=2.213}, shieldImpact = "contact", weaponBonus = "dualWeaponDamage", travelCm = 27.43 },
          { name = "飞斧-红眼", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.4, duration = 2.17, impactSeconds = 0.745, pose = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/MaleThug_DoubleAxe/MaleThug_DoubleAxe_Skill_03.MaleThug_DoubleAxe_Skill_03", start=0.465, impact=0.745, finish=1.005}, shieldImpact = "projectile", weaponBonus = "dualWeaponDamage", travelCm = 22.62 },
          { name = "左闪踢人", kind = "special", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0.4, duration = 4.5, impactSeconds = 1.27, pose = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/MaleThug_DoubleAxe/MaleThug_DoubleAxe_Attack_06.MaleThug_DoubleAxe_Attack_06", start=1.190, impact=1.470, finish=1.730}, shieldImpact = "contact", travelCm = 93.55 },
        },
      },
    },
    moves = {
      { name = "自动连招-5连击", kind = "normal", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0, duration = 10.16, impactSeconds = 1.437, pose = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/MaleThug_Axe/MaleThug_Axe_SpecialAttack_06.MaleThug_Axe_SpecialAttack_06", start=1.457, impact=1.737, finish=1.997}, shieldImpact = "contact", travelCm = 29.95 },
      { name = "反击下砸", kind = "special", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0.4, duration = 3.63, impactSeconds = 0.552, pose = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/MaleThug_Axe/MaleThug_Axe_HeavyAttack.MaleThug_Axe_HeavyAttack", start=0.272, impact=0.552, finish=0.812}, shieldImpact = "contact", travelCm = 36.06 },
      { name = "前冲2连击", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.3, duration = 5.47, impactSeconds = 0.434, pose = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/MaleThug_Axe/MaleThug_Axe_SpecialAttack_02.MaleThug_Axe_SpecialAttack_02", start=1.554, impact=1.834, finish=2.094}, shieldImpact = "contact", travelCm = 24.34 },
      { name = "劈砍+后撤攻击", kind = "special", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0.4, duration = 5.37, impactSeconds = 0.814, pose = {asset="/HuaShira/Characters/Monster/MaleThug/Animation/MaleThug_Axe/MaleThug_Axe_SpecialAttack_09.MaleThug_Axe_SpecialAttack_09", start=1.334, impact=1.614, finish=1.874}, shieldImpact = "contact", travelCm = 14.77 },
    },
  },
  ["005_ModDog"] = {
    name = "狂犬",
    actors = { "BP_Monster_Dog_C", "BP_Monster_Dog_Summon_C", "BP_Monster_FlameDog_C", "BP_Monster_FlameDog_Summon_C", "BP_Monster_GoldenDog_C", "BP_Monster_GoldenDog_Summon_C" },
    capsules = {
      ["BP_Monster_Dog_C"] = {radius=57.5, height=80.5},
      ["BP_Monster_Dog_Summon_C"] = {radius=57.5, height=80.5},
      ["BP_Monster_FlameDog_C"] = {radius=57.5, height=80.5},
      ["BP_Monster_FlameDog_Summon_C"] = {radius=57.5, height=80.5},
      ["BP_Monster_GoldenDog_C"] = {radius=57.5, height=80.5},
      ["BP_Monster_GoldenDog_Summon_C"] = {radius=57.5, height=80.5},
    },
    armorWear = {
      ["BP_Monster_Dog_C"] = {contact=0.3},
      ["BP_Monster_Dog_Summon_C"] = {contact=0.3},
      ["BP_Monster_FlameDog_C"] = {contact=0.3},
      ["BP_Monster_FlameDog_Summon_C"] = {contact=0.3},
      ["BP_Monster_GoldenDog_C"] = {contact=0.3},
      ["BP_Monster_GoldenDog_Summon_C"] = {contact=0.3},
    },
    bloodResistances = {
      ["BP_Monster_Dog_C"] = {small=-0.16, burst=-0.16},
      ["BP_Monster_Dog_Summon_C"] = {small=-0.16, burst=-0.16},
      ["BP_Monster_FlameDog_C"] = {small=1, burst=1},
      ["BP_Monster_FlameDog_Summon_C"] = {small=-0.16, burst=-0.16},
      ["BP_Monster_GoldenDog_C"] = {small=-0.16, burst=-0.16},
      ["BP_Monster_GoldenDog_Summon_C"] = {small=-0.16, burst=-0.16},
    },
    frostResistances = {
      ["BP_Monster_Dog_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_Dog_Summon_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_FlameDog_C"] = {ice=-0.3, duration=-0.3},
      ["BP_Monster_FlameDog_Summon_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_GoldenDog_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_GoldenDog_Summon_C"] = {ice=-0.16, duration=-0.16},
    },
    lightningResistances = {
      ["BP_Monster_Dog_C"] = {damage=-0.16},
      ["BP_Monster_Dog_Summon_C"] = {damage=-0.16},
      ["BP_Monster_FlameDog_C"] = {damage=0.6},
      ["BP_Monster_FlameDog_Summon_C"] = {damage=-0.16},
      ["BP_Monster_GoldenDog_C"] = {damage=-0.16},
      ["BP_Monster_GoldenDog_Summon_C"] = {damage=-0.16},
    },
    poisonResistances = {
      ["BP_Monster_Dog_C"] = {damage=0.6, buildup=0.6},
      ["BP_Monster_Dog_Summon_C"] = {damage=0.6, buildup=0.6},
      ["BP_Monster_FlameDog_C"] = {damage=1, buildup=1},
      ["BP_Monster_FlameDog_Summon_C"] = {damage=0.6, buildup=0.6},
      ["BP_Monster_GoldenDog_C"] = {damage=0.6, buildup=0.6},
      ["BP_Monster_GoldenDog_Summon_C"] = {damage=0.6, buildup=0.6},
    },
    codexIcons = {
      ["BP_Monster_Dog_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_Dog_w.T_BP_Monster_Dog_w",
    },
    remnantClasses = {
      ["/PBZCombatAsset/ActorData/Mobs/005_ModDog/BP_Monster_Dog.BP_Monster_Dog_C"] = "狂犬",
    },
    trainerRegions = {
      ["BP_Monster_Dog_C"] = "FuJiZhiLin",
    },
    hpBase = 250,
    pressureBase = 100.0,
    variantPressure = {
      ["BP_Monster_Dog_Summon_C"] = 20.0,
      ["BP_Monster_FlameDog_Summon_C"] = 20.0,
      ["BP_Monster_GoldenDog_Summon_C"] = 20.0,
    },
    attackBase = 100.0,
    variantAttack = {
      ["BP_Monster_Dog_Summon_C"] = 20.0,
      ["BP_Monster_FlameDog_Summon_C"] = 20.0,
      ["BP_Monster_GoldenDog_Summon_C"] = 20.0,
    },
    inflictionBase = 1000.0,
    displayAsset = "/HuaShira/Characters/Monster/Sick_Dog/Sick_Dog.Sick_Dog",
    idlePose = "/HuaShira/Characters/Monster/Sick_Dog/Anim/Sick_Dog_Battle_Idle.Sick_Dog_Battle_Idle",
    moves = {
      { name = "原地飞扑", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 1.6, impactSeconds = 0.423, pose = {asset="/HuaShira/Characters/Monster/Sick_Dog/Anim/Sick_Dog_LightAttack_02.Sick_Dog_LightAttack_02", start=0.143, impact=0.423, finish=0.683}, shieldImpact = "contact", travelCm = 36.77, hitWindows = {0.4231,0.5731} },
      { name = "右跑咬人", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 2.0, impactSeconds = 0.943, pose = {asset="/HuaShira/Characters/Monster/Sick_Dog/Anim/Sick_Dog_DodgeAttack_R.Sick_Dog_DodgeAttack_R", start=0.663, impact=0.943, finish=1.203}, shieldImpact = "contact", travelCm = 624.74, hitWindows = {0.9426,1.0926} },
    },
  },
  ["006_GoldMaskMan"] = {
    name = "金面",
    actors = { "BP_Monster_GoldMaskMan_C" },
    capsules = {
      ["BP_Monster_GoldMaskMan_C"] = {radius=55, height=100},
    },
    armorWear = {
      ["BP_Monster_GoldMaskMan_C"] = {contact=0.2},
    },
    bloodResistances = {
      ["BP_Monster_GoldMaskMan_C"] = {small=0.3},
    },
    lightningResistances = {
      ["BP_Monster_GoldMaskMan_C"] = {damage=0.3},
    },
    poisonResistances = {
      ["BP_Monster_GoldMaskMan_C"] = {damage=0.3, buildup=0.3},
    },
    codexIcons = {
      ["BP_Monster_GoldMaskMan_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_GoldMaskMan_w.T_BP_Monster_GoldMaskMan_w",
    },
    remnantClasses = {
      ["/Game/RenewalContent/Actors/Mobs/Normal/BP_Monster_GoldMaskMan.BP_Monster_GoldMaskMan_C"] = "金面",
    },
    trainerRegions = {
      ["BP_Monster_GoldMaskMan_C"] = "DengDingShanDao",
    },
    hpBase = 1700,
    qiBase = 1100.0,
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 1000.0,
    displayAsset = "/HuaShira/Characters/Monster/MaskAssassin_Gold/MaskAssassin_Gold.MaskAssassin_Gold",
    appearance = { offset={ X=0, Y=0, Z=-0.498795 } },
    idlePose = "/HuaShira/Characters/Monster/MaskAssassin_Gold/Animation/MaskAssassin_Gold_Battle_Idle.MaskAssassin_Gold_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/Monster/MaskAssassin_Gold/Weapon/MaskAssassin_Gold_Blade.MaskAssassin_Gold_Blade", parent="body", socket="weapon_r_Socket" },
      },
    },
    displayParts = {
      { name="Mask", asset="/HuaShira/Characters/Monster/MaskAssassin_Gold/MaskAssassin_Gold_Mask.MaskAssassin_Gold_Mask", parent="body", socket="Pt_Mask_Point" },
    },
    moves = {
      { name = "中攻击", kind = "normal", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0, duration = 1.63, impactSeconds = 0.25, pose = {asset="/HuaShira/Characters/Monster/MaskAssassin_Gold/Animation/MaskAssassin_Gold_Skill_02_3.MaskAssassin_Gold_Skill_02_3", start=0.000, impact=0.200, finish=0.400}, shieldImpact = "contact" },
      { name = "前冲蓝眼", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.4, duration = 3.66, impactSeconds = 1.404, pose = {asset="/HuaShira/Characters/Monster/MaskAssassin_Gold/Animation/MaskAssassin_Gold_DodgeAttack_F_01.MaskAssassin_Gold_DodgeAttack_F_01", start=2.307, impact=2.671, finish=3.009}, shieldImpact = "contact" },
      { name = "左闪位移攻击", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.4, duration = 4.23, impactSeconds = 1.848, pose = {asset="/HuaShira/Characters/Monster/MaskAssassin_Gold/Animation/MaskAssassin_Gold_DodgeAttack_L_01.MaskAssassin_Gold_DodgeAttack_L_01", start=2.538, impact=2.902, finish=3.240}, shieldImpact = "contact" },
      { name = "二连", kind = "special", mult = 0.6, pressure = 0.6, weight = 100, costShare = 0.2, duration = 3.0, impactSeconds = 0.838, pose = {asset="/HuaShira/Characters/Monster/MaskAssassin_Gold/Animation/MaskAssassin_Gold_Skill_02_1.MaskAssassin_Gold_Skill_02_1", start=0.558, impact=0.838, finish=1.098}, shieldImpact = "contact" },
    },
  },
  ["007_ArrowMan_Bow"] = {
    name = "羽弓客 / 火弓客",
    actors = { "BP_Monster_ArrowMan_Bow_C", "BP_Monster_ArrowMan_FireBow_C" },
    capsules = {
      ["BP_Monster_ArrowMan_Bow_C"] = {radius=70, height=120},
      ["BP_Monster_ArrowMan_FireBow_C"] = {radius=70, height=120},
    },
    armorWear = {
      ["BP_Monster_ArrowMan_Bow_C"] = {contact=0.2},
      ["BP_Monster_ArrowMan_FireBow_C"] = {contact=0.2},
    },
    codexNames = {
      ["BP_Monster_ArrowMan_Bow_C"] = "羽弓客",
      ["BP_Monster_ArrowMan_FireBow_C"] = "火弓客",
    },
    codexIcons = {
      ["BP_Monster_ArrowMan_Bow_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_ArrowMan_Bow_w.T_BP_Monster_ArrowMan_Bow_w",
      ["BP_Monster_ArrowMan_FireBow_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_ArrowMan_FireBow_w.T_BP_Monster_ArrowMan_FireBow_w",
    },
    remnantClasses = {
      ["/PBZCombatAsset/ActorData/Mobs/007_ArrowMan_Bow/BP_Monster_ArrowMan_Bow.BP_Monster_ArrowMan_Bow_C"] = "羽弓客",
      ["/PBZCombatAsset/ActorData/Mobs/007_ArrowMan_Bow/BP_Monster_ArrowMan_FireBow.BP_Monster_ArrowMan_FireBow_C"] = "火弓客",
    },
    trainerRegions = {
      ["BP_Monster_ArrowMan_Bow_C"] = "XiGu",
      ["BP_Monster_ArrowMan_FireBow_C"] = "HouJie",
    },
    hpBase = 550,
    qiBase = 400.0,
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 1000.0,
    displayAsset = "/HuaShira/Characters/Monster/ArrowMan/ArrowMan_Normal.ArrowMan_Normal",
    idlePose = "/HuaShira/Characters/Monster/ArrowMan/Animation/ArrowMan_Normal/ArrowMan_Normal_Battle_Idle.ArrowMan_Normal_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_l", asset="/HuaShira/Characters/Monster/ArrowMan/Weapon/ArrowMan_Bow.ArrowMan_Bow", parent="body", socket="weapon_l", scale3D={ X=1.2, Y=1.2, Z=1.2 } },
      },
    },
    variants = {
      ["BP_Monster_ArrowMan_FireBow_C"] = {
        displayAsset = "/HuaShira/Characters/Monster/ArrowMan/ArrowMan_Fire.ArrowMan_Fire",
        displayParts = {
        },
        idlePose = "/HuaShira/Characters/Monster/ArrowMan/Animation/ArrowMan_Normal/ArrowMan_Normal_Battle_Idle.ArrowMan_Normal_Battle_Idle",
        moves = {
          { name = "反击", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 4.17, impactSeconds = 0.564, pose = {asset="/HuaShira/Characters/Monster/ArrowMan/Animation/ArrowMan_Normal/ArrowMan_Normal_Skill_05.ArrowMan_Normal_Skill_05", start=0.284, impact=0.564, finish=0.824}, shieldImpact = "contact", hitWindows = {0.5637,0.6460,1.1747,1.2677,1.8283,2.5004} },
          { name = "前突进", kind = "normal", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0, duration = 5.23, impactSeconds = 2.836, pose = {asset="/HuaShira/Characters/Monster/ArrowMan/Animation/ArrowMan_Normal/ArrowMan_Normal_Skill_04.ArrowMan_Normal_Skill_04", start=2.556, impact=2.836, finish=3.096}, shieldImpact = "contact", hitWindows = {0.0000,0.5008,1.0050,2.0515,2.8357,2.9534} },
          { name = "普通射击", kind = "normal", mult = 0.5, pressure = 1.0, weight = 100, costShare = 0, duration = 2.5, impactSeconds = 0.909, pose = {asset="/HuaShira/Characters/Monster/ArrowMan/Animation/ArrowMan_Normal/ArrowMan_Normal_MiddleAttack.ArrowMan_Normal_MiddleAttack", start=0.629, impact=0.909, finish=1.169}, fire = 0.3, shieldImpact = "projectile", hitWindows = {0.9090,1.8179} },
        },
      },
    },
    moves = {
      { name = "反击", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 4.17, impactSeconds = 0.564, pose = {asset="/HuaShira/Characters/Monster/ArrowMan/Animation/ArrowMan_Normal/ArrowMan_Normal_Skill_05.ArrowMan_Normal_Skill_05", start=0.284, impact=0.564, finish=0.824}, shieldImpact = "contact", travelCm = 30.97, hitWindows = {0.5637,0.6460,1.1747,1.2677,1.8283,2.5004} },
      { name = "前突进", kind = "normal", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0, duration = 5.23, impactSeconds = 2.836, pose = {asset="/HuaShira/Characters/Monster/ArrowMan/Animation/ArrowMan_Normal/ArrowMan_Normal_Skill_04.ArrowMan_Normal_Skill_04", start=2.556, impact=2.836, finish=3.096}, shieldImpact = "contact", travelCm = 66.12, hitWindows = {0.0000,0.5008,1.0050,2.0515,2.8357,2.9534} },
      { name = "普通射击", kind = "normal", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0, duration = 2.5, impactSeconds = 0.909, pose = {asset="/HuaShira/Characters/Monster/ArrowMan/Animation/ArrowMan_Normal/ArrowMan_Normal_MiddleAttack.ArrowMan_Normal_MiddleAttack", start=0.629, impact=0.909, finish=1.169}, shieldImpact = "projectile", hitWindows = {0.9090,1.8179} },
    },
  },
  ["008_GreatBladeMan"] = {
    name = "横刀：毕峰 / 火刀：祝原",
    actors = { "BP_Monster_GreatBladeMan_C", "BP_Monster_HuoDaoDuiZhang_C" },
    capsules = {
      ["BP_Monster_GreatBladeMan_C"] = {radius=105, height=165},
      ["BP_Monster_HuoDaoDuiZhang_C"] = {radius=70, height=160},
    },
    armorWear = {
      ["BP_Monster_GreatBladeMan_C"] = {contact=3},
      ["BP_Monster_HuoDaoDuiZhang_C"] = {contact=3},
    },
    bloodResistances = {
      ["BP_Monster_GreatBladeMan_C"] = {small=0.3, burst=0.3},
      ["BP_Monster_HuoDaoDuiZhang_C"] = {small=0.3, burst=0.3},
    },
    frostResistances = {
      ["BP_Monster_GreatBladeMan_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_HuoDaoDuiZhang_C"] = {ice=-0.16, duration=-0.16},
    },
    poisonResistances = {
      ["BP_Monster_GreatBladeMan_C"] = {damage=0.3, buildup=0.3},
      ["BP_Monster_HuoDaoDuiZhang_C"] = {damage=0.3, buildup=0.3},
    },
    codexNames = {
      ["BP_Monster_GreatBladeMan_C"] = "横刀：毕峰",
      ["BP_Monster_HuoDaoDuiZhang_C"] = "火刀：祝原",
    },
    codexIcons = {
      ["BP_Monster_GreatBladeMan_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_GreatBladeMan_w.T_BP_Monster_GreatBladeMan_w",
      ["BP_Monster_HuoDaoDuiZhang_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_HuoDaoDuiZhang_w.T_BP_Monster_HuoDaoDuiZhang_w",
    },
    hpBase = 9000,
    qiBase = 2400.0,
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/Boss/BladeMan/BladeMan.BladeMan",
    idlePose = "/HuaShira/Characters/Boss/BladeMan/ReAnim/Locomotion/BladeMan_Battle_Idle.BladeMan_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/Boss/BladeMan/Weapon/BladeMan_Weapon.BladeMan_Weapon", parent="body", socket="weapon_r_Socket" },
      },
      {
        { name="weapon_r", asset="/HuaShira/Characters/EliteMonster/HuoDaoDuiZhang/Weapon/HuoDaoDuiZhang_Weapon.HuoDaoDuiZhang_Weapon", parent="body", socket="weapon_r" },
      },
    },
    weaponSet = 1,
    variantWeaponSet = {
      ["BP_Monster_HuoDaoDuiZhang_C"] = 2,
    },
    variants = {
      ["BP_Monster_HuoDaoDuiZhang_C"] = {
        displayAsset = "/HuaShira/Characters/EliteMonster/HuoDaoDuiZhang/SkinParts/HuoDaoDuiZhang_Body.HuoDaoDuiZhang_Body",
        displayParts = {
          { name="CA_BladeManFire_Cloth_04", asset="/HuaShira/Characters/Boss/BladeMan/BladeMan_Fire/SkinParts/Cloth/CA_BladeManFire_Cloth_04.CA_BladeManFire_Cloth_04", parent="body", cloth=true },
          { name="CA_BladeManFire_Cloth_05", asset="/HuaShira/Characters/Boss/BladeMan/BladeMan_Fire/SkinParts/Cloth/CA_BladeManFire_Cloth_05.CA_BladeManFire_Cloth_05", parent="body", cloth=true },
          { name="CA_BladeManFire_Cloth_01", asset="/HuaShira/Characters/Boss/BladeMan/BladeMan_Fire/SkinParts/Cloth/CA_BladeManFire_Cloth_01.CA_BladeManFire_Cloth_01", parent="body", cloth=true },
          { name="CA_BladeManFire_Cloth_02", asset="/HuaShira/Characters/Boss/BladeMan/BladeMan_Fire/SkinParts/Cloth/CA_BladeManFire_Cloth_02.CA_BladeManFire_Cloth_02", parent="body", cloth=true },
          { name="CA_BladeManFire_Cloth_03", asset="/HuaShira/Characters/Boss/BladeMan/BladeMan_Fire/SkinParts/Cloth/CA_BladeManFire_Cloth_03.CA_BladeManFire_Cloth_03", parent="body", cloth=true },
        },
        idlePose = "/HuaShira/Characters/EliteMonster/HuoDaoDuiZhang/Anim/HuoDaoDuiZhang_Battle_Idle.HuoDaoDuiZhang_Battle_Idle",
        moves = {
          { name = "超级大跳劈红眼", kind = "normal", mult = 1.2, pressure = 1, weight = 100, costShare = 0, duration = 4.33, impactSeconds = 1.706, pose = {asset="/HuaShira/Characters/EliteMonster/HuoDaoDuiZhang/Anim/HuoDaoDuiZhang_Skill_07.HuoDaoDuiZhang_Skill_07", start=1.426, impact=1.706, finish=1.966}, shieldImpact = "contact", hitWindows = {1.7057,1.8031,1.8031,1.8365} },
          { name = "前冲跳跃砍黑光", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.5, duration = 4.03, impactSeconds = 1.96, pose = {asset="/HuaShira/Characters/EliteMonster/HuoDaoDuiZhang/Anim/HuoDaoDuiZhang_Skill_04.HuoDaoDuiZhang_Skill_04", start=1.680, impact=1.960, finish=2.220}, shieldImpact = "contact", hitWindows = {1.9603,2.0732,2.1160,2.1493,2.3091,2.3424} },
          { name = "后撤大劈", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.5, duration = 4.73, impactSeconds = 1.693, pose = {asset="/HuaShira/Characters/EliteMonster/HuoDaoDuiZhang/Anim/HuoDaoDuiZhang_Skill_02.HuoDaoDuiZhang_Skill_02", start=1.413, impact=1.693, finish=1.953}, shieldImpact = "contact", hitWindows = {1.6927,1.8170,1.8642,1.8975,2.0220,2.0554} },
          { name = "特殊攻击-2连攻击", kind = "special", mult = 0.7, pressure = 0.7, weight = 100, costShare = 0.4, duration = 2.6, impactSeconds = 0.225, pose = {asset="/HuaShira/Characters/EliteMonster/HuoDaoDuiZhang/Anim/HuoDaoDuiZhang_Attack_02_A.HuoDaoDuiZhang_Attack_02_A", start=0.000, impact=0.225, finish=0.485}, shieldImpact = "contact", hitWindows = {0.2246,0.3588,0.9468,1.1216} },
        },
      },
    },
    moves = {
      { name = "重砍", kind = "normal", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0, duration = 2.8, impactSeconds = 1.186, pose = {asset="/HuaShira/Characters/Boss/BladeMan/ReAnim/Skill/BladeMan_Attack_01.BladeMan_Attack_01", start=0.906, impact=1.186, finish=1.446}, shieldImpact = "contact", hitWindows = {1.1858,1.2517} },
      { name = "黑光转身重劈", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 2.6, impactSeconds = 0.995, pose = {asset="/HuaShira/Characters/Boss/BladeMan/Animation/BladeMan_Attack_02_A.BladeMan_Attack_02_A", start=0.715, impact=0.995, finish=1.255}, shieldImpact = "contact", hitWindows = {0.9952,1.0945} },
      { name = "特殊攻击-2连挥砍", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 3.17, impactSeconds = 1.037, pose = {asset="/HuaShira/Characters/Boss/BladeMan/Animation/BladeMan_Attack_01_A.BladeMan_Attack_01_A", start=0.757, impact=1.037, finish=1.297}, shieldImpact = "contact", hitWindows = {1.0374,1.1717,1.7897,1.9276} },
      { name = "防御撞击", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.5, duration = 4.17, impactSeconds = 1.038, pose = {asset="/HuaShira/Characters/Boss/BladeMan/ReAnim/Skill/BladeMan_Combo_04_A.BladeMan_Combo_04_A", start=0.758, impact=1.038, finish=1.298}, shieldImpact = "contact", hitWindows = {1.0377,1.1069} },
    },
  },
  ["009_HeavyCrossBowManNew"] = {
    name = "重弩客——颜色，紫绿（重弩客）",
    actors = { "BP_Monster_CrossBow_C", "BP_Monster_CrossBow_Base_C", "BP_Monster_CrossBow_Trap_C" },
    armorWear = {
      ["BP_Monster_CrossBow_C"] = {contact=0.3},
      ["BP_Monster_CrossBow_Trap_C"] = {contact=0.3},
    },
    bloodResistances = {
      ["BP_Monster_CrossBow_C"] = {small=0.3, burst=0.3},
    },
    frostResistances = {
      ["BP_Monster_CrossBow_C"] = {ice=-0.16, duration=-0.16},
    },
    lightningResistances = {
      ["BP_Monster_CrossBow_C"] = {damage=-0.16},
    },
    poisonResistances = {
      ["BP_Monster_CrossBow_C"] = {damage=0.3, buildup=0.3},
    },
    codexIcons = {
      ["BP_Monster_CrossBow_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_CrossBow_w.T_BP_Monster_CrossBow_w",
    },
    remnantClasses = {
      ["/PBZCombatAsset/ActorData/Mobs/009_HeavyCrossBowManNew/BP_Monster_CrossBow.BP_Monster_CrossBow_C"] = "重弩客——颜色，紫绿（重弩客）",
    },
    trainerRegions = {
      ["BP_Monster_CrossBow_C"] = "ZhengDaoDaYing",
    },
    hpBase = 900,
    qiBase = 100.0,
    variantQi = {
      ["BP_Monster_CrossBow_Base_C"] = 0,
    },
    pressureBase = 100.0,
    variantPressure = {
      ["BP_Monster_CrossBow_Base_C"] = 0,
    },
    attackBase = 100.0,
    variantAttack = {
      ["BP_Monster_CrossBow_Base_C"] = 0,
    },
    inflictionBase = 1000.0,
    variantInfliction = {
      ["BP_Monster_CrossBow_Base_C"] = 0,
    },
    displayAsset = "/HuaShira/Characters/Monster/ArrowMan/ArrowMan_CrossBow.ArrowMan_CrossBow",
    idlePose = "/HuaShira/Characters/Monster/ArrowMan/Animation/ArrowMan_CrossBow/ArrowMan_CrossBow_Battle_Idle.ArrowMan_CrossBow_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/EliteMonster/CrossbowMan/Weapon/CrossbowMan_Bow.CrossbowMan_Bow", parent="body", socket="weapon_r_Socket" },
      },
    },
    moves = {
      { name = "全方位驱散攻击", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 3.57, impactSeconds = 1.02, pose = {asset="/HuaShira/Characters/Monster/ArrowMan/Animation/ArrowMan_CrossBow/ArrowMan_CrossBow_SpecialSkill_02.ArrowMan_CrossBow_SpecialSkill_02", start=0.740, impact=1.020, finish=1.280}, shieldImpact = "contact", hitWindows = {1.0199,1.1699} },
      { name = "正面驱散攻击", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 4.1, impactSeconds = 1.28, pose = {asset="/HuaShira/Characters/Monster/ArrowMan/Animation/ArrowMan_CrossBow/ArrowMan_CrossBow_SpecialSkill_01.ArrowMan_CrossBow_SpecialSkill_01", start=1.000, impact=1.280, finish=1.540}, shieldImpact = "contact", hitWindows = {1.2796,1.4296} },
    },
  },
  ["010_BombMan"] = {
    name = "爆弹客 / 冰爆客 / 毒爆客",
    actors = { "BP_Monster_BombMan_C", "BP_Monster_BombMan_Ice_C", "BP_Monster_BombMan_Poison_C" },
    capsules = {
      ["BP_Monster_BombMan_C"] = {radius=100, height=120},
      ["BP_Monster_BombMan_Ice_C"] = {radius=100, height=120},
      ["BP_Monster_BombMan_Poison_C"] = {radius=100, height=120},
    },
    bloodResistances = {
      ["BP_Monster_BombMan_C"] = {small=-0.16, burst=-0.16},
      ["BP_Monster_BombMan_Ice_C"] = {small=0.3, burst=0.3},
      ["BP_Monster_BombMan_Poison_C"] = {small=-0.16, burst=-0.16},
    },
    frostResistances = {
      ["BP_Monster_BombMan_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_BombMan_Ice_C"] = {ice=1, duration=1},
      ["BP_Monster_BombMan_Poison_C"] = {ice=0.3, duration=0.3},
    },
    lightningResistances = {
      ["BP_Monster_BombMan_C"] = {damage=-0.16},
      ["BP_Monster_BombMan_Ice_C"] = {damage=-0.3},
      ["BP_Monster_BombMan_Poison_C"] = {damage=-0.16},
    },
    poisonResistances = {
      ["BP_Monster_BombMan_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_BombMan_Poison_C"] = {damage=1, buildup=1},
    },
    codexNames = {
      ["BP_Monster_BombMan_C"] = "爆弹客",
      ["BP_Monster_BombMan_Ice_C"] = "冰爆客",
      ["BP_Monster_BombMan_Poison_C"] = "毒爆客",
    },
    codexIcons = {
      ["BP_Monster_BombMan_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_BombMan_w.T_BP_Monster_BombMan_w",
      ["BP_Monster_BombMan_Ice_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_BombManIce_w.T_BP_Monster_BombManIce_w",
      ["BP_Monster_BombMan_Poison_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_BombManPoison_w.T_BP_Monster_BombManPoison_w",
    },
    remnantClasses = {
      ["/PBZCombatAsset/ActorData/Mobs/010_BombMan/BP_Monster_BombMan.BP_Monster_BombMan_C"] = "爆弹客",
      ["/PBZCombatAsset/ActorData/Mobs/010_BombMan/BP_Monster_BombMan_Ice.BP_Monster_BombMan_Ice_C"] = "冰爆客",
      ["/PBZCombatAsset/ActorData/Mobs/010_BombMan/BP_Monster_BombMan_Poison.BP_Monster_BombMan_Poison_C"] = "毒爆客",
    },
    trainerRegions = {
      ["BP_Monster_BombMan_C"] = "XiGu",
      ["BP_Monster_BombMan_Ice_C"] = "FuJiZhiLin",
      ["BP_Monster_BombMan_Poison_C"] = "MeiGuHu",
    },
    hpBase = 1500,
    qiBase = 1000.0,
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 1000.0,
    displayAsset = "/HuaShira/Characters/Monster/BombMan/BombMan.BombMan",
    idlePose = "/HuaShira/Characters/Monster/BombMan/Anim/BombMan_Idle.BombMan_Idle",
    displayParts = {
      { name="CA_BombMan_Cloth01", asset="/HuaShira/Characters/Monster/BombMan/SkinParts/CA_BombMan_Cloth01.CA_BombMan_Cloth01", parent="body", cloth=true },
    },
    variants = {
      ["BP_Monster_BombMan_Ice_C"] = {
        displayAsset = "/HuaShira/Characters/Monster/BombMan/BombMan_Bing.BombMan_Bing",
        displayParts = {
        },
        idlePose = "/HuaShira/Characters/Monster/BombMan/Anim/BombMan_Idle.BombMan_Idle",
        moves = {
          { name = "右踢人", kind = "normal", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0, duration = 4.17, impactSeconds = 1.627, pose = {asset="/HuaShira/Characters/Monster/BombMan/Select/BombMan_Skill_C3.BombMan_Skill_C3", start=1.347, impact=1.627, finish=1.887}, shieldImpact = "contact" },
          { name = "左右打人", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.4, duration = 4.07, impactSeconds = 0.831, pose = {asset="/HuaShira/Characters/Monster/BombMan/Select/BombMan_Skill_C2_A.BombMan_Skill_C2_A", start=1.481, impact=1.761, finish=2.021}, shieldImpact = "contact" },
          { name = "转转", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.4, duration = 5.35, impactSeconds = 2.025, pose = {asset="/HuaShira/Characters/Monster/BombMan/Select/BombMan_Skill_C1_A.BombMan_Skill_C1_A", start=2.665, impact=2.945, finish=3.205}, shieldImpact = "contact" },
        },
      },
      ["BP_Monster_BombMan_Poison_C"] = {
        displayAsset = "/HuaShira/Characters/Monster/BombMan/BombMan_Du.BombMan_Du",
        displayParts = {
        },
        idlePose = "/HuaShira/Characters/Monster/BombMan/Anim/BombMan_Idle.BombMan_Idle",
        moves = {
          { name = "右踢人", kind = "normal", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0, duration = 4.17, impactSeconds = 1.627, pose = {asset="/HuaShira/Characters/Monster/BombMan/Select/BombMan_Skill_C3.BombMan_Skill_C3", start=1.347, impact=1.627, finish=1.887}, shieldImpact = "contact" },
          { name = "左右打人", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.4, duration = 4.07, impactSeconds = 0.831, pose = {asset="/HuaShira/Characters/Monster/BombMan/Select/BombMan_Skill_C2_A.BombMan_Skill_C2_A", start=1.481, impact=1.761, finish=2.021}, shieldImpact = "contact" },
          { name = "转转", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.4, duration = 5.35, impactSeconds = 2.025, pose = {asset="/HuaShira/Characters/Monster/BombMan/Select/BombMan_Skill_C1_A.BombMan_Skill_C1_A", start=2.665, impact=2.945, finish=3.205}, shieldImpact = "contact" },
        },
      },
    },
    moves = {
      { name = "右踢人", kind = "normal", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0, duration = 4.17, impactSeconds = 1.627, pose = {asset="/HuaShira/Characters/Monster/BombMan/Select/BombMan_Skill_C3.BombMan_Skill_C3", start=1.347, impact=1.627, finish=1.887}, shieldImpact = "contact" },
      { name = "左右打人", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.4, duration = 4.07, impactSeconds = 0.831, pose = {asset="/HuaShira/Characters/Monster/BombMan/Select/BombMan_Skill_C2_A.BombMan_Skill_C2_A", start=1.481, impact=1.761, finish=2.021}, shieldImpact = "contact" },
      { name = "转转", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.4, duration = 5.35, impactSeconds = 2.025, pose = {asset="/HuaShira/Characters/Monster/BombMan/Select/BombMan_Skill_C1_A.BombMan_Skill_C1_A", start=2.665, impact=2.945, finish=3.205}, shieldImpact = "contact" },
    },
  },
  ["011_IronMaskMan"] = {
    name = "铁面",
    actors = { "BP_Monster_IronMaskMan_C" },
    capsules = {
      ["BP_Monster_IronMaskMan_C"] = {radius=60, height=100},
    },
    armorWear = {
      ["BP_Monster_IronMaskMan_C"] = {contact=0.3},
    },
    bloodResistances = {
      ["BP_Monster_IronMaskMan_C"] = {small=0.3},
    },
    lightningResistances = {
      ["BP_Monster_IronMaskMan_C"] = {damage=0.3},
    },
    poisonResistances = {
      ["BP_Monster_IronMaskMan_C"] = {damage=0.3, buildup=0.3},
    },
    codexIcons = {
      ["BP_Monster_IronMaskMan_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_IronMaskMan_w.T_BP_Monster_IronMaskMan_w",
    },
    remnantClasses = {
      ["/Game/RenewalContent/Actors/Mobs/Normal/BP_Monster_IronMaskMan.BP_Monster_IronMaskMan_C"] = "铁面",
    },
    trainerRegions = {
      ["BP_Monster_IronMaskMan_C"] = "DengDingShanDao",
    },
    hpBase = 1100,
    qiBase = 800.0,
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 1000.0,
    displayAsset = "/HuaShira/Characters/Monster/MaskAssassin_Gold/MaskAssassin_Gold.MaskAssassin_Gold",
    appearance = { offset={ X=0, Y=0, Z=-0.498795 }, materials={ [0]="/Game/PBZContent/Characters/EliteMonster/MaskAssassin/Material/B/MI_EliteMonster_MaskAssassin_B_Cloth.MI_EliteMonster_MaskAssassin_B_Cloth", [1]="/Game/PBZContent/Characters/EliteMonster/MaskAssassin/Material/B/MI_EliteMonster_MaskAssassin_B_Cloth.MI_EliteMonster_MaskAssassin_B_Cloth", [2]="/Game/PBZContent/Characters/EliteMonster/MaskAssassin/Material/B/MI_EliteMonster_MaskAssassin_B_Cloth.MI_EliteMonster_MaskAssassin_B_Cloth", [3]="/Game/PBZContent/Characters/EliteMonster/MaskAssassin/Material/B/MI_EliteMonster_MaskAssassin_B_Cloth.MI_EliteMonster_MaskAssassin_B_Cloth", [4]="/Game/PBZContent/Characters/EliteMonster/MaskAssassin/Material/B/MI_EliteMonster_MaskAssassin_B_Cloth.MI_EliteMonster_MaskAssassin_B_Cloth", [5]="/Game/PBZContent/Characters/EliteMonster/MaskAssassin/Material/B/MI_EliteMonster_MaskAssassin_B_Armor.MI_EliteMonster_MaskAssassin_B_Armor", [6]="/Game/PBZContent/Characters/EliteMonster/MaskAssassin/Material/B/MI_EliteMonster_MaskAssassin_B_Armor.MI_EliteMonster_MaskAssassin_B_Armor", [7]="/Game/PBZContent/Characters/EliteMonster/MaskAssassin/Material/B/MI_EliteMonster_MaskAssassin_B_Armor.MI_EliteMonster_MaskAssassin_B_Armor" } },
    idlePose = "/HuaShira/Characters/EliteMonster/MaskAssassin/MaskAssassin_Iron/Animation/Locomotion/MaskAssassin_Iron_Idle_Battle.MaskAssassin_Iron_Idle_Battle",
    weaponSets = {
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/EliteMonster/MaskAssassin/MaskAssassin_Iron/Weapon/MaskAssassin_Iron_Blade.MaskAssassin_Iron_Blade", parent="body", socket="weapon_r_Socket" },
      },
    },
    displayParts = {
      { name="Mask", asset="/HuaShira/Characters/Monster/MaskAssassin_Gold/MaskAssassin_Iron_Mask.MaskAssassin_Iron_Mask", parent="body", socket="Pt_Mask_Point" },
    },
    moves = {
      { name = "大力劈砍", kind = "normal", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0, duration = 2.4, impactSeconds = 0.53, pose = {asset="/HuaShira/Characters/EliteMonster/MaskAssassin/MaskAssassin_Iron/Animation/Skill/MaskAssassin_Iron_Combo_01_D.MaskAssassin_Iron_Combo_01_D", start=0.775, impact=1.195, finish=1.200}, shieldImpact = "contact" },
      { name = "闪现后撤攻击", kind = "special", mult = 1.3, pressure = 1.3, weight = 100, costShare = 0.3, duration = 4.2, impactSeconds = 0.593, pose = {asset="/HuaShira/Characters/EliteMonster/MaskAssassin/MaskAssassin_Iron/Animation/Skill/MaskAssassin_Iron_Combo_01_B.MaskAssassin_Iron_Combo_01_B", start=1.075, impact=1.411, finish=1.723}, shieldImpact = "contact" },
      { name = "闪现攻击", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.3, duration = 2.1, impactSeconds = 0.5, pose = {asset="/HuaShira/Characters/EliteMonster/MaskAssassin/MaskAssassin_Iron/Animation/Skill/MaskAssassin_Iron_Combo_02_A.MaskAssassin_Iron_Combo_02_A", start=0.620, impact=0.900, finish=0.900}, shieldImpact = "contact" },
      { name = "前滚攻击", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.3, duration = 2.56, impactSeconds = 0.934, pose = {asset="/HuaShira/Characters/EliteMonster/MaskAssassin/MaskAssassin_Iron/Animation/Skill/MaskAssassin_Iron_Dodge_F.MaskAssassin_Iron_Dodge_F", start=1.912, impact=2.388, finish=2.400}, shieldImpact = "contact" },
    },
  },
  ["012_MBoss"] = {
    name = "昆仑叛教者：荒行子",
    actors = { "BP_Monster_MBoss_C" },
    capsules = {
      ["BP_Monster_MBoss_C"] = {radius=60, height=150},
    },
    armorWear = {
      ["BP_Monster_MBoss_C"] = {contact=0.3},
    },
    bloodResistances = {
      ["BP_Monster_MBoss_C"] = {small=0.6, burst=0.3},
    },
    frostResistances = {
      ["BP_Monster_MBoss_C"] = {ice=-0.16, duration=-0.16},
    },
    lightningResistances = {
      ["BP_Monster_MBoss_C"] = {damage=-0.16},
    },
    poisonResistances = {
      ["BP_Monster_MBoss_C"] = {damage=0.3, buildup=0.3},
    },
    codexIcons = {
      ["BP_Monster_MBoss_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_MBoss_w.T_BP_Monster_MBoss_w",
    },
    hpBase = 9000,
    qiBase = 2400.0,
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/EliteBoss/MBoss/MBoss.MBoss",
    idlePose = "/HuaShira/Characters/EliteBoss/MBoss/Anim/MBoss_Idle_Battle.MBoss_Idle_Battle",
    weaponSets = {
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/EliteBoss/MBoss/Weapon/MBoss_Weapon.MBoss_Weapon", parent="body", socket="weapon_r_Socket" },
      },
    },
    displayParts = {
      { name="MBoss_Upcloth", asset="/HuaShira/Characters/EliteBoss/MBoss/SkinParts/MBoss_Upcloth.MBoss_Upcloth", parent="body" },
      { name="MBossSwordBag_Skin", asset="/HuaShira/Characters/EliteBoss/MBoss/SkinParts/MBossSwordBag_Skin.MBossSwordBag_Skin", parent="body" },
      { name="MBoss_LowerCloth", asset="/HuaShira/Characters/EliteBoss/MBoss/SkinParts/MBoss_LowerCloth.MBoss_LowerCloth", parent="body" },
    },
    moves = {
      { name = "转身砸", kind = "normal", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0, duration = 3.15, impactSeconds = 0.562, pose = {asset="/HuaShira/Characters/EliteBoss/MBoss/Anim/MBoss_Combo_04_B.MBoss_Combo_04_B", start=0.632, impact=0.912, finish=1.172}, shieldImpact = "contact" },
      { name = "远程横扫", kind = "special", mult = 1.0, pressure = 1.0, weight = 300, costShare = 0.3, duration = 2.8, impactSeconds = 0.751, pose = {asset="/HuaShira/Characters/EliteBoss/MBoss/Anim/MBoss_Range_01_A.MBoss_Range_01_A", start=1.000, impact=1.151, finish=1.400}, shieldImpact = "contact" },
      { name = "舍身跳劈", kind = "special", mult = 1.0, pressure = 1.0, weight = 300, costShare = 0.4, duration = 3.3, impactSeconds = 1.362, pose = {asset="/HuaShira/Characters/EliteBoss/MBoss/Anim/MBoss_Combo_02_C.MBoss_Combo_02_C", start=1.282, impact=1.562, finish=1.822}, shieldImpact = "contact" },
      { name = "单手下砸", kind = "special", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0.4, duration = 3.84, impactSeconds = 1.096, pose = {asset="/HuaShira/Characters/EliteBoss/MBoss/Anim/MBoss_Combo_05_B1.MBoss_Combo_05_B1", start=0.816, impact=1.096, finish=1.356}, shieldImpact = "contact" },
    },
  },
  ["013_MBossVariants"] = {
    name = "荒行子：撕裂锯轮",
    actors = { "BP_Monster_MBossVariants_C" },
    capsules = {
      ["BP_Monster_MBossVariants_C"] = {radius=60, height=150},
    },
    armorWear = {
      ["BP_Monster_MBossVariants_C"] = {contact=0.3},
    },
    bloodResistances = {
      ["BP_Monster_MBossVariants_C"] = {small=0.6, burst=0.3},
    },
    frostResistances = {
      ["BP_Monster_MBossVariants_C"] = {ice=-0.16, duration=-0.16},
    },
    lightningResistances = {
      ["BP_Monster_MBossVariants_C"] = {damage=-0.3},
    },
    poisonResistances = {
      ["BP_Monster_MBossVariants_C"] = {damage=0.6, buildup=0.6},
    },
    codexIcons = {
      ["BP_Monster_MBossVariants_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_MBossVariants_w.T_BP_Monster_MBossVariants_w",
    },
    hpBase = 10000,
    qiBase = 3000.0,
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 2500.0,
    displayAsset = "/HuaShira/Characters/EliteBoss/MBoss_II/MbossVariants_invs.MbossVariants_invs",
    idlePose = "/HuaShira/Characters/EliteBoss/MBoss_II/Anim/Locomotion/MbossVariants_Idle.MbossVariants_Idle",
    weaponSets = {
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/EliteBoss/MBoss/Weapon/MBoss_Weapon.MBoss_Weapon", parent="body", socket="weapon_r_Socket" },
      },
    },
    displayParts = {
      { name="MBossVariants_Body", asset="/HuaShira/Characters/EliteBoss/MBoss_II/SkinParts/MBossVariants_Body.MBossVariants_Body", parent="body" },
      { name="MBossVariants_LowerBodyCloth", asset="/HuaShira/Characters/EliteBoss/MBoss_II/SkinParts/MBossVariants_LowerBodyCloth.MBossVariants_LowerBodyCloth", parent="body" },
      { name="MBossVariants_WeaponHead", asset="/HuaShira/Characters/EliteBoss/MBoss_II/SkinParts/MBossVariants_WeaponHead.MBossVariants_WeaponHead", parent="body" },
    },
    moves = {
      { name = "四连蓝眼", kind = "normal", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0, duration = 6.63, impactSeconds = 0.68, pose = {asset="/HuaShira/Characters/EliteBoss/MBoss_II/Anim/MbossVariants_Skill_C4.MbossVariants_Skill_C4", start=0.400, impact=0.680, finish=0.940}, shieldImpact = "contact" },
      { name = "回旋黑刀", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.4, duration = 2.6, impactSeconds = 0.998, pose = {asset="/HuaShira/Characters/EliteBoss/MBoss_II/Anim/MBoss_P2_Skill_19.MBoss_P2_Skill_19", start=1.118, impact=1.398, finish=1.658}, shieldImpact = "contact" },
      { name = "转身黑刀", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.4, duration = 3.07, impactSeconds = 1.032, pose = {asset="/HuaShira/Characters/EliteBoss/MBoss_II/Anim/MbossVariants_SpecialAttack_C4.MbossVariants_SpecialAttack_C4", start=1.352, impact=1.632, finish=1.892}, shieldImpact = "contact" },
      { name = "螺旋冲刺", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.5, duration = 4.5, impactSeconds = 1.577, pose = {asset="/HuaShira/Characters/EliteBoss/MBoss_II/Anim/MBoss_P2_Skill_18.MBoss_P2_Skill_18", start=1.297, impact=1.577, finish=1.837}, shieldImpact = "contact" },
    },
  },
  ["014_JadeMaskMan"] = {
    name = "玉面郎君",
    actors = { "BP_Monster_JadeMaskMan_C" },
    capsules = {
      ["BP_Monster_JadeMaskMan_C"] = {radius=60, height=100},
    },
    bloodResistances = {
      ["BP_Monster_JadeMaskMan_C"] = {small=0.3},
    },
    lightningResistances = {
      ["BP_Monster_JadeMaskMan_C"] = {damage=0.3},
    },
    poisonResistances = {
      ["BP_Monster_JadeMaskMan_C"] = {damage=0.3, buildup=0.3},
    },
    codexIcons = {
      ["BP_Monster_JadeMaskMan_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_JadeMaskMan_w.T_BP_Monster_JadeMaskMan_w",
    },
    hpBase = 9000,
    qiBase = 2400.0,
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/Monster/MaskAssassin_Gold/MaskAssassin_Gold.MaskAssassin_Gold",
    appearance = { offset={ X=0, Y=0, Z=-0.498795 }, materials={ [0]="/Game/PBZContent/Characters/Boss/MaskAssassin_Jade/Material/MI_Boss_MaskAssassin_Jade_Cloth.MI_Boss_MaskAssassin_Jade_Cloth", [1]="/Game/PBZContent/Characters/Boss/MaskAssassin_Jade/Material/MI_Boss_MaskAssassin_Jade_Cloth.MI_Boss_MaskAssassin_Jade_Cloth", [2]="/Game/PBZContent/Characters/Boss/MaskAssassin_Jade/Material/MI_Boss_MaskAssassin_Jade_Cloth.MI_Boss_MaskAssassin_Jade_Cloth", [3]="/Game/PBZContent/Characters/Boss/MaskAssassin_Jade/Material/MI_Boss_MaskAssassin_Jade_Cloth.MI_Boss_MaskAssassin_Jade_Cloth", [4]="/Game/PBZContent/Characters/Boss/MaskAssassin_Jade/Material/MI_Boss_MaskAssassin_Jade_Cloth.MI_Boss_MaskAssassin_Jade_Cloth", [5]="/Game/PBZContent/Characters/Boss/MaskAssassin_Jade/Material/MI_Boss_MaskAssassin_Jade_Armor.MI_Boss_MaskAssassin_Jade_Armor", [6]="/Game/PBZContent/Characters/Boss/MaskAssassin_Jade/Material/MI_Boss_MaskAssassin_Jade_Armor.MI_Boss_MaskAssassin_Jade_Armor" } },
    idlePose = "/HuaShira/Characters/Monster/MaskAssassin_Gold/MaskAssassin_Jade/Animation/Jade_Idle_Battle.Jade_Idle_Battle",
    weaponSets = {
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/Monster/MaskAssassin_Gold/MaskAssassin_Jade/Weapon/MaskAssassin_Jade_Chakram_R.MaskAssassin_Jade_Chakram_R", parent="body", socket="weapon_r_Socket" },
        { name="weapon_l_Socket", asset="/HuaShira/Characters/Monster/MaskAssassin_Gold/MaskAssassin_Jade/Weapon/MaskAssassin_Jade_Chakram_L.MaskAssassin_Jade_Chakram_L", parent="body", socket="weapon_l_Socket" },
      },
    },
    displayParts = {
      { name="Mask", asset="/HuaShira/Characters/Monster/MaskAssassin_Gold/MaskAssassin_Jade_Mask.MaskAssassin_Jade_Mask", parent="body", socket="Pt_Mask_Point" },
    },
    moves = {
      { name = "分身斩", kind = "normal", mult = 0.8, pressure = 0.8, weight = 200, costShare = 0, duration = 6.11, impactSeconds = 1.69, pose = {asset="/HuaShira/Characters/Monster/MaskAssassin_Gold/Animation/MaskAssassin_Gold_DodgeAttack_F_01.MaskAssassin_Gold_DodgeAttack_F_01", start=2.410, impact=2.690, finish=2.950}, shieldImpact = "contact" },
      { name = "转身右斩黑光", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.4, duration = 2.5, impactSeconds = 0.767, pose = {asset="/HuaShira/Characters/Monster/MaskAssassin_Gold/MaskAssassin_Jade/Animation/Jade_HeavyAttack_01.Jade_HeavyAttack_01", start=0.687, impact=0.967, finish=1.227}, shieldImpact = "contact" },
      { name = "合斩", kind = "special", mult = 0.5, pressure = 0.5, weight = 100, costShare = 0.2, duration = 1.7, impactSeconds = 0.352, pose = {asset="/HuaShira/Characters/Monster/MaskAssassin_Gold/MaskAssassin_Jade/Animation/Jade_LightAttack_02.Jade_LightAttack_02", start=0.272, impact=0.552, finish=0.812}, shieldImpact = "contact" },
      { name = "半圆斩", kind = "special", mult = 0.5, pressure = 0.5, weight = 100, costShare = 0.3, duration = 2.21, impactSeconds = 0.506, pose = {asset="/HuaShira/Characters/Monster/MaskAssassin_Gold/MaskAssassin_Jade/Animation/Jade_HeavyAttack_02.Jade_HeavyAttack_02", start=0.726, impact=1.006, finish=1.266}, shieldImpact = "contact" },
    },
  },
  ["015_PowerMan"] = {
    name = "力者和锯者",
    actors = { "BP_Monster_PowerMan_C", "BP_Monster_PowerMan_P2_C" },
    capsules = {
      ["BP_Monster_PowerMan_C"] = {radius=120, height=250},
      ["BP_Monster_PowerMan_P2_C"] = {radius=120, height=250},
    },
    bloodResistances = {
      ["BP_Monster_PowerMan_C"] = {small=0.3, burst=0.6},
      ["BP_Monster_PowerMan_P2_C"] = {small=-0.16, burst=0.3},
    },
    frostResistances = {
      ["BP_Monster_PowerMan_C"] = {ice=0.6, duration=0.6},
      ["BP_Monster_PowerMan_P2_C"] = {ice=0.6, duration=0.6},
    },
    poisonResistances = {
      ["BP_Monster_PowerMan_C"] = {damage=0.6, buildup=0.6},
      ["BP_Monster_PowerMan_P2_C"] = {damage=-0.3, buildup=-0.3},
    },
    codexNames = {
      ["BP_Monster_PowerMan_C"] = "力者和锯者",
      ["BP_Monster_PowerMan_P2_C"] = "力者：石破天惊之态",
    },
    codexIcons = {
      ["BP_Monster_PowerMan_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_PowerMan_w.T_BP_Monster_PowerMan_w",
      ["BP_Monster_PowerMan_P2_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_PowerMan_P2_w.T_BP_Monster_PowerMan_P2_w",
    },
    hpBase = 10000,
    qiBase = 2400.0,
    variantQi = {
      ["BP_Monster_PowerMan_P2_C"] = 4000.0,
    },
    pressureBase = 150.0,
    attackBase = 150.0,
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/EliteBoss/PowerMan/SkinParts/PowerSawMan_Body.PowerSawMan_Body",
    idlePose = "/HuaShira/Characters/EliteBoss/PowerMan/Anim/PowerMan_Battle_Idle.PowerMan_Battle_Idle",
    displayParts = {
      { name="Saw", asset="/HuaShira/Characters/Boss/SawMan/Weapon/SawMan_Saw.SawMan_Saw", parent="body", socket="weapon_l001" },
      { name="CA_PowerSawMan_Cloth02", asset="/HuaShira/Characters/EliteBoss/PowerMan/SkinParts/CA_PowerSawMan_Cloth02.CA_PowerSawMan_Cloth02", parent="body", cloth=true },
      { name="CA_PowerSawMan_Cloth03", asset="/HuaShira/Characters/EliteBoss/PowerMan/SkinParts/CA_PowerSawMan_Cloth03.CA_PowerSawMan_Cloth03", parent="body", cloth=true },
      { name="CA_PowerSawMan_Cloth04", asset="/HuaShira/Characters/EliteBoss/PowerMan/SkinParts/CA_PowerSawMan_Cloth04.CA_PowerSawMan_Cloth04", parent="body", cloth=true },
      { name="CA_PowerSawMan_Cloth05", asset="/HuaShira/Characters/EliteBoss/PowerMan/SkinParts/CA_PowerSawMan_Cloth05.CA_PowerSawMan_Cloth05", parent="body", cloth=true },
      { name="CA_PowerSawMan_Cloth06", asset="/HuaShira/Characters/EliteBoss/PowerMan/SkinParts/CA_PowerSawMan_Cloth06.CA_PowerSawMan_Cloth06", parent="body", cloth=true },
      { name="CA_PowerSawMan_Cloth01", asset="/HuaShira/Characters/EliteBoss/PowerMan/SkinParts/CA_PowerSawMan_Cloth01.CA_PowerSawMan_Cloth01", parent="body", cloth=true },
    },
    variants = {
      ["BP_Monster_PowerMan_P2_C"] = {
        displayAsset = "/HuaShira/Characters/EliteBoss/PowerMan_P2/SkinParts/PowerMan_P2_Body.PowerMan_P2_Body",
        displayParts = {
          { name="CA_PowerManP2_Cloth01", asset="/HuaShira/Characters/EliteBoss/PowerMan_P2/SkinParts/CA_PowerManP2_Cloth01.CA_PowerManP2_Cloth01", parent="body", cloth=true },
          { name="CA_PowerManP2_Cloth02", asset="/HuaShira/Characters/EliteBoss/PowerMan_P2/SkinParts/CA_PowerManP2_Cloth02.CA_PowerManP2_Cloth02", parent="body", cloth=true },
          { name="CA_PowerManP2_Cloth03", asset="/HuaShira/Characters/EliteBoss/PowerMan_P2/SkinParts/CA_PowerManP2_Cloth03.CA_PowerManP2_Cloth03", parent="body", cloth=true },
        },
        idlePose = "/HuaShira/Characters/EliteBoss/PowerMan_P2/Anim/PowerMan_P2_Battle_Idle.PowerMan_P2_Battle_Idle",
        moves = {
          { name = "大臭脚", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 3.67, impactSeconds = 1.324, pose = {asset="/HuaShira/Characters/EliteBoss/PowerMan_P2/Anim/PowerMan_P2_Skill_08.PowerMan_P2_Skill_08", start=1.044, impact=1.324, finish=1.584}, shieldImpact = "contact", hitWindows = {1.3241,1.4080,1.4324,1.7678} },
          { name = "飞天大草", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.5, duration = 3.97, impactSeconds = 1.386, pose = {asset="/HuaShira/Characters/EliteBoss/PowerMan_P2/Anim/PowerMan_P2_Skill_06.PowerMan_P2_Skill_06", start=1.106, impact=1.386, finish=1.646}, shieldImpact = "contact", hitWindows = {1.3863,1.4895,1.5274,1.8652} },
          { name = "左闪攻击", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.5, duration = 4.57, impactSeconds = 2.101, pose = {asset="/HuaShira/Characters/EliteBoss/PowerMan_P2/Anim/PowerMan_P2_Skill_12_L_Success.PowerMan_P2_Skill_12_L_Success", start=1.821, impact=2.101, finish=2.361}, shieldImpact = "contact", hitWindows = {2.1008,2.4439} },
          { name = "特殊攻击-打左边", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 4.67, impactSeconds = 0.341, pose = {asset="/HuaShira/Characters/EliteBoss/PowerMan_P2/Anim/PowerMan_P2_Skill_04_L.PowerMan_P2_Skill_04_L", start=0.061, impact=0.341, finish=0.601}, shieldImpact = "contact", hitWindows = {0.3405,0.7362,1.2609,1.5531,2.2046,2.3336} },
        },
      },
    },
    moves = {
      { name = "打左边", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 3.33, impactSeconds = 1.978, pose = {asset="/HuaShira/Characters/EliteBoss/PowerMan/Anim/PowerMan_Atk_FL_02.PowerMan_Atk_FL_02", start=1.698, impact=1.978, finish=2.238}, shieldImpact = "contact", hitWindows = {1.9781,2.1023} },
      { name = "后撤拍地", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 2.0, impactSeconds = 1.116, pose = {asset="/HuaShira/Characters/EliteBoss/PowerMan/Anim/PowerMan_GEx_01_Miss.PowerMan_GEx_01_Miss", start=0.836, impact=1.116, finish=1.376}, shieldImpact = "contact", hitWindows = {1.1156,1.1999,1.2235,1.2719} },
      { name = "特殊攻击-横抡后撤一步", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.5, duration = 3.83, impactSeconds = 1.172, pose = {asset="/HuaShira/Characters/EliteBoss/PowerMan/Anim/PowerMan_Skill_05.PowerMan_Skill_05", start=0.892, impact=1.172, finish=1.432}, shieldImpact = "contact", hitWindows = {1.1717,1.8326} },
      { name = "单发扔石头", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.5, duration = 3.83, impactSeconds = 0.988, pose = {asset="/HuaShira/Characters/EliteBoss/PowerMan/Anim/PowerMan_Skill_10.PowerMan_Skill_10", start=0.708, impact=0.988, finish=1.248}, shieldImpact = "contact", hitWindows = {0.9880,1.5290,1.5457,1.5790} },
    },
  },
  ["016_MobManElite"] = {
    name = "癫狂暴徒铁杀",
    actors = { "BP_Monster_MobMan_Elite_C", "BP_Monster_MobMan_Elite_Sword_C" },
    capsules = {
      ["BP_Monster_MobMan_Elite_C"] = {radius=60, height=115.2},
      ["BP_Monster_MobMan_Elite_Sword_C"] = {radius=60, height=115.2},
    },
    armorWear = {
      ["BP_Monster_MobMan_Elite_C"] = {contact=3},
      ["BP_Monster_MobMan_Elite_Sword_C"] = {contact=0.3},
    },
    lightningResistances = {
      ["BP_Monster_MobMan_Elite_C"] = {damage=-0.16},
      ["BP_Monster_MobMan_Elite_Sword_C"] = {damage=-0.16},
    },
    poisonResistances = {
      ["BP_Monster_MobMan_Elite_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_MobMan_Elite_Sword_C"] = {damage=-0.16, buildup=-0.16},
    },
    codexNames = {
      ["BP_Monster_MobMan_Elite_C"] = "癫狂暴徒铁杀",
      ["BP_Monster_MobMan_Elite_Sword_C"] = "痴狂暴徒：残钢",
    },
    codexIcons = {
      ["BP_Monster_MobMan_Elite_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_MobMan_Elite_w.T_BP_Monster_MobMan_Elite_w",
      ["BP_Monster_MobMan_Elite_Sword_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_MobMan_Elite_Sword_w.T_BP_Monster_MobMan_Elite_Sword_w",
    },
    hpBase = 9000,
    variantHp = {
      ["BP_Monster_MobMan_Elite_Sword_C"] = 6000.0,
    },
    qiBase = 2400.0,
    variantQi = {
      ["BP_Monster_MobMan_Elite_Sword_C"] = 2000.0,
    },
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/EliteMonster/MaleThug_Elite/SkinParts/MaleThug_Elite_Body.MaleThug_Elite_Body",
    idlePose = "/HuaShira/Characters/EliteMonster/MaleThug_Elite/Anim/MaleThug_Battle_Idle.MaleThug_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/EliteMonster/MaleThug_Elite/Weapon/MaleThug_Elite_Axe.MaleThug_Elite_Axe", parent="body", socket="weapon_r_Socket" },
      },
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/EliteMonster/MaleThug_Elite/Weapon/MaleThug_Elite_Weapon.MaleThug_Elite_Weapon", parent="body", socket="weapon_r_Socket" },
      },
    },
    weaponSet = 1,
    variantWeaponSet = {
      ["BP_Monster_MobMan_Elite_Sword_C"] = 2,
    },
    displayParts = {
      { name="CA_MaleThug_Elit_Cloth01", asset="/HuaShira/Characters/EliteMonster/MaleThug_Elite/SkinParts/CA_MaleThug_Elit_Cloth01.CA_MaleThug_Elit_Cloth01", parent="body", cloth=true },
    },
    variants = {
      ["BP_Monster_MobMan_Elite_Sword_C"] = {
        moves = {
          { name = "右上挥击", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 3.8, impactSeconds = 0.893, pose = {asset="/HuaShira/Characters/EliteMonster/MaleThug_Elite/Anim/MaleThug_Elite_Melee_01_B.MaleThug_Elite_Melee_01_B", start=0.613, impact=0.893, finish=1.153}, shieldImpact = "contact", hitWindows = {0.8929,0.9929} },
          { name = "下劈", kind = "special", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0.4, duration = 2.96, impactSeconds = 0.841, pose = {asset="/HuaShira/Characters/EliteMonster/MaleThug_Elite/Anim/ThrowTemp/Weapon_Sword/MaleThug_Elite_Sword_Attack_AA.MaleThug_Elite_Sword_Attack_AA", start=0.561, impact=0.841, finish=1.101}, shieldImpact = "contact", hitWindows = {0.8408,0.9684} },
          { name = "前冲2连击", kind = "special", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0.3, duration = 5.6, impactSeconds = 0.996, pose = {asset="/HuaShira/Characters/EliteMonster/MaleThug_Elite/Anim/ThrowTemp/Weapon_Sword/MaleThug_Elite_Sword_SpecialAttack_02.MaleThug_Elite_Sword_SpecialAttack_02", start=1.494, impact=1.774, finish=3.195}, shieldImpact = "contact", hitWindows = {0.9960,1.2912,2.0490,2.3744}, contacts = {{impactSeconds=2.049, poseTime=2.935, mult=1.0, pressure=1}} },
          { name = "戳+翻身劈", kind = "special", mult = 0.7, pressure = 0.7, weight = 100, costShare = 0.5, duration = 3.5, impactSeconds = 0.616, pose = {asset="/HuaShira/Characters/EliteMonster/MaleThug_Elite/Anim/ThrowTemp/Weapon_Sword/MaleThug_Elite_Sword_Attack_AAAB.MaleThug_Elite_Sword_Attack_AAAB", start=0.336, impact=0.616, finish=0.876}, shieldImpact = "contact", hitWindows = {0.6156,0.7438,1.5316,1.7415} },
        },
      },
    },
    moves = {
      { name = "右上挥击", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 3.8, impactSeconds = 0.876, pose = {asset="/HuaShira/Characters/EliteMonster/MaleThug_Elite/Anim/MaleThug_Elite_Melee_01_B.MaleThug_Elite_Melee_01_B", start=0.596, impact=0.876, finish=1.136}, shieldImpact = "contact", hitWindows = {0.8765,0.9874} },
      { name = "前冲左挥", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 5.67, impactSeconds = 2.07, pose = {asset="/HuaShira/Characters/EliteMonster/MaleThug_Elite/Anim/MaleThug_Elite_Melee_02.MaleThug_Elite_Melee_02", start=1.790, impact=2.070, finish=2.330}, shieldImpact = "contact", hitWindows = {2.0701,2.1701} },
      { name = "左挥击", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 4.67, impactSeconds = 1.177, pose = {asset="/HuaShira/Characters/EliteMonster/MaleThug_Elite/Anim/MaleThug_Elite_Melee_01_A.MaleThug_Elite_Melee_01_A", start=0.897, impact=1.177, finish=1.437}, shieldImpact = "contact", hitWindows = {1.1766,1.3583} },
      { name = "冲刺跳劈", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 5.63, impactSeconds = 1.736, pose = {asset="/HuaShira/Characters/EliteMonster/MaleThug_Elite/Anim/MaleThug_Elite_Melee_03.MaleThug_Elite_Melee_03", start=1.456, impact=1.736, finish=1.996}, shieldImpact = "contact", hitWindows = {1.7363,1.8838} },
    },
  },
  ["017_IllnessCrow"] = {
    name = "乌鸦",
    actors = { "BP_Monster_Eagle_C", "BP_Monster_IllnessCrow_Base_C", "BP_Monster_IllnessCrow_Claw_C" },
    capsules = {
      ["BP_Monster_IllnessCrow_Claw_C"] = {radius=12, height=100},
    },
    armorWear = {
      ["BP_Monster_Eagle_C"] = {contact=0.2},
      ["BP_Monster_IllnessCrow_Claw_C"] = {contact=0.2},
    },
    bloodResistances = {
      ["BP_Monster_Eagle_C"] = {small=-0.16, burst=-0.16},
      ["BP_Monster_IllnessCrow_Claw_C"] = {small=-0.16, burst=-0.16},
    },
    frostResistances = {
      ["BP_Monster_Eagle_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_IllnessCrow_Claw_C"] = {ice=-0.16, duration=-0.16},
    },
    lightningResistances = {
      ["BP_Monster_Eagle_C"] = {damage=-0.16},
      ["BP_Monster_IllnessCrow_Claw_C"] = {damage=-0.16},
    },
    poisonResistances = {
      ["BP_Monster_Eagle_C"] = {damage=0.6, buildup=0.6},
      ["BP_Monster_IllnessCrow_Claw_C"] = {damage=0.6, buildup=0.6},
    },
    codexIcons = {
      ["BP_Monster_IllnessCrow_Claw_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_IllnessCrow_Claw_w.T_BP_Monster_IllnessCrow_Claw_w",
    },
    remnantClasses = {
      ["/PBZCombatAsset/ActorData/Mobs/017_IllnessCrow/BP_Monster_IllnessCrow_Claw.BP_Monster_IllnessCrow_Claw_C"] = "乌鸦",
    },
    trainerRegions = {
      ["BP_Monster_IllnessCrow_Claw_C"] = "FuJiZhiLin",
    },
    hpBase = 250,
    pressureBase = 100.0,
    variantPressure = {
      ["BP_Monster_IllnessCrow_Base_C"] = 0,
    },
    attackBase = 100.0,
    variantAttack = {
      ["BP_Monster_IllnessCrow_Base_C"] = 0,
    },
    inflictionBase = 1000.0,
    variantInfliction = {
      ["BP_Monster_IllnessCrow_Base_C"] = 0,
    },
    displayAsset = "/HuaShira/Characters/Monster/IllnessCrow/IllnessCrow.IllnessCrow",
    idlePose = "/HuaShira/Characters/Monster/IllnessCrow/Anim/IllnessCrow_Battle_fly_Idle.IllnessCrow_Battle_fly_Idle",
    moves = {
      { name = "后撤+前冲2连抓", kind = "normal", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0, duration = 4.37, impactSeconds = 1.894, pose = {asset="/HuaShira/Characters/Monster/IllnessCrow/Anim/New/IllnessCrow_SpecialAttack_04.IllnessCrow_SpecialAttack_04", start=1.614, impact=1.894, finish=2.154}, shieldImpact = "contact", travelCm = 1522.71, hitWindows = {1.8935,2.0435,2.3325,2.4825} },
      { name = "左后飞+前冲+2连踢", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 4.47, impactSeconds = 2.092, pose = {asset="/HuaShira/Characters/Monster/IllnessCrow/Anim/New/IllnessCrow_SpecialAttack_05.IllnessCrow_SpecialAttack_05", start=1.707, impact=1.987, finish=2.830}, shieldImpact = "contact", travelCm = 2394.35, hitWindows = {2.0920,2.1830,2.6160,2.6607,2.7950,2.8283}, contacts = {{impactSeconds=2.616, poseTime=2.437, mult=0.8, pressure=0.8, travelCm=2842.17}, {impactSeconds=2.795, poseTime=2.570, mult=0.8, pressure=0.8, travelCm=2887.06}} },
      { name = "后撤+前冲3连琢", kind = "special", mult = 0.5, pressure = 0.5, weight = 100, costShare = 0.2, duration = 4.4, impactSeconds = 1.347, pose = {asset="/HuaShira/Characters/Monster/IllnessCrow/Anim/New/IllnessCrow_SpecialAttack_03.IllnessCrow_SpecialAttack_03", start=1.118, impact=1.398, finish=2.276}, shieldImpact = "contact", travelCm = 1049.34, hitWindows = {1.3470,1.5582,1.8360,2.0340,2.1940,2.3440}, contacts = {{impactSeconds=1.836, poseTime=1.745, mult=0.5, pressure=0.5, travelCm=1426.43}, {impactSeconds=2.194, poseTime=2.016, mult=0.5, pressure=0.5, travelCm=1554.12}} },
      { name = "右后飞+前冲3连琢", kind = "normal", mult = 0.6, pressure = 0.6, weight = 100, costShare = 0, duration = 5.67, impactSeconds = 2.444, pose = {asset="/HuaShira/Characters/Monster/IllnessCrow/Anim/New/IllnessCrow_SpecialAttack_01.IllnessCrow_SpecialAttack_01", start=2.164, impact=2.444, finish=2.704}, shieldImpact = "contact", travelCm = 1533.44, hitWindows = {2.4435,2.5935,3.0933,3.2433,3.7351,3.8579} },
    },
  },
  ["019_Vessel_Vagrant"] = {
    name = "“癫秀才”",
    actors = { "BP_Monster_Vessel_Vagrant_C", "BP_Monster_Vessel_Vagrant_ForDangHui_C", "BP_Monster_Vessel_Vagrant_Summon_C", "BP_Monster_Vessel_Vagrant_Trash_C" },
    capsules = {
      ["BP_Monster_Vessel_Vagrant_C"] = {radius=60, height=115.2},
      ["BP_Monster_Vessel_Vagrant_ForDangHui_C"] = {radius=60, height=115.2},
      ["BP_Monster_Vessel_Vagrant_Summon_C"] = {radius=60, height=115.2},
      ["BP_Monster_Vessel_Vagrant_Trash_C"] = {radius=60, height=115.2},
    },
    armorWear = {
      ["BP_Monster_Vessel_Vagrant_C"] = {contact=0.2},
      ["BP_Monster_Vessel_Vagrant_ForDangHui_C"] = {contact=0.2},
      ["BP_Monster_Vessel_Vagrant_Summon_C"] = {contact=0.2},
      ["BP_Monster_Vessel_Vagrant_Trash_C"] = {contact=0.2},
    },
    bloodResistances = {
      ["BP_Monster_Vessel_Vagrant_C"] = {small=1, burst=1, nonMeat=true},
      ["BP_Monster_Vessel_Vagrant_ForDangHui_C"] = {small=1, burst=1, nonMeat=true},
      ["BP_Monster_Vessel_Vagrant_Summon_C"] = {small=1, burst=1, nonMeat=true},
      ["BP_Monster_Vessel_Vagrant_Trash_C"] = {small=1, burst=1, nonMeat=true},
    },
    frostResistances = {
      ["BP_Monster_Vessel_Vagrant_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_Vessel_Vagrant_ForDangHui_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_Vessel_Vagrant_Summon_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_Vessel_Vagrant_Trash_C"] = {ice=0.3, duration=0.3},
    },
    lightningResistances = {
      ["BP_Monster_Vessel_Vagrant_C"] = {damage=-0.16},
      ["BP_Monster_Vessel_Vagrant_ForDangHui_C"] = {damage=-0.16},
      ["BP_Monster_Vessel_Vagrant_Summon_C"] = {damage=-0.16},
      ["BP_Monster_Vessel_Vagrant_Trash_C"] = {damage=-0.16},
    },
    poisonResistances = {
      ["BP_Monster_Vessel_Vagrant_C"] = {damage=1, buildup=1},
      ["BP_Monster_Vessel_Vagrant_ForDangHui_C"] = {damage=1, buildup=1},
      ["BP_Monster_Vessel_Vagrant_Summon_C"] = {damage=1, buildup=1},
      ["BP_Monster_Vessel_Vagrant_Trash_C"] = {damage=1, buildup=1},
    },
    codexIcons = {
      ["BP_Monster_Vessel_Vagrant_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_Vessel_Vagrant_w.T_BP_Monster_Vessel_Vagrant_w",
    },
    remnantClasses = {
      ["/PBZCombatAsset/ActorData/Mobs/019_Vessel_Vagrant/BP_Monster_Vessel_Vagrant.BP_Monster_Vessel_Vagrant_C"] = "“癫秀才”",
    },
    trainerRegions = {
      ["BP_Monster_Vessel_Vagrant_C"] = "LuJiaCun",
    },
    hpBase = 1100,
    variantHp = {
      ["BP_Monster_Vessel_Vagrant_ForDangHui_C"] = 600.0,
      ["BP_Monster_Vessel_Vagrant_Summon_C"] = 1300.0,
      ["BP_Monster_Vessel_Vagrant_Trash_C"] = 120.0,
    },
    qiBase = 700.0,
    variantQi = {
      ["BP_Monster_Vessel_Vagrant_ForDangHui_C"] = 400.0,
      ["BP_Monster_Vessel_Vagrant_Summon_C"] = 800.0,
      ["BP_Monster_Vessel_Vagrant_Trash_C"] = 200.0,
    },
    pressureBase = 100.0,
    variantPressure = {
      ["BP_Monster_Vessel_Vagrant_ForDangHui_C"] = 50.0,
    },
    attackBase = 100.0,
    variantAttack = {
      ["BP_Monster_Vessel_Vagrant_ForDangHui_C"] = 50.0,
    },
    inflictionBase = 1000.0,
    displayAsset = "/HuaShira/Characters/Monster/Vessel/Vessel_Vagrant/Vessel_Vagrant.Vessel_Vagrant",
    idlePose = "/HuaShira/Characters/Monster/Vessel/Vessel_Vagrant/Anim/Vessel_Vagrant_Idle.Vessel_Vagrant_Idle",
    moves = {
      { name = "攻击", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 3.17, impactSeconds = 0.875, pose = {asset="/HuaShira/Characters/Monster/Vessel/Vessel_Vagrant/Anim/Vessel_Vagrant_MiddleAttack_03.Vessel_Vagrant_MiddleAttack_03", start=0.595, impact=0.875, finish=1.135}, shieldImpact = "contact", hitWindows = {0.8745,0.9945} },
      { name = "前冲攻击", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 3.83, impactSeconds = 1.162, pose = {asset="/HuaShira/Characters/Monster/Vessel/Vessel_Vagrant/Anim/Vessel_Vagrant_HeavyAttack_01.Vessel_Vagrant_HeavyAttack_01", start=0.882, impact=1.162, finish=1.422}, shieldImpact = "contact", hitWindows = {1.1618,1.2818} },
      { name = "用力左挥", kind = "normal", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0, duration = 2.83, impactSeconds = 0.638, pose = {asset="/HuaShira/Characters/Monster/Vessel/Vessel_Vagrant/Anim/Vessel_Vagrant_MiddleAttack_01.Vessel_Vagrant_MiddleAttack_01", start=0.358, impact=0.638, finish=0.898}, shieldImpact = "contact", hitWindows = {0.6376,0.7576} },
      { name = "前踏左挥", kind = "normal", mult = 0.6, pressure = 0.6, weight = 100, costShare = 0, duration = 2.2, impactSeconds = 0.606, pose = {asset="/HuaShira/Characters/Monster/Vessel/Vessel_Vagrant/Anim/Vessel_Vagrant_LightAttack_01.Vessel_Vagrant_LightAttack_01", start=0.326, impact=0.606, finish=0.866}, shieldImpact = "contact", hitWindows = {0.6060,0.7060} },
    },
  },
  ["020_Vessel_Woman"] = {
    name = "“村花姐”",
    actors = { "BP_Monster_Vessel_Woman_C", "BP_Monster_Vessel_Woman_ForDangHui_C", "BP_Monster_Vessel_Woman_Summon_C", "BP_Monster_Vessel_Woman_Trash_C" },
    capsules = {
      ["BP_Monster_Vessel_Woman_C"] = {radius=50, height=96},
      ["BP_Monster_Vessel_Woman_ForDangHui_C"] = {radius=50, height=96},
      ["BP_Monster_Vessel_Woman_Summon_C"] = {radius=50, height=96},
      ["BP_Monster_Vessel_Woman_Trash_C"] = {radius=50, height=96},
    },
    armorWear = {
      ["BP_Monster_Vessel_Woman_C"] = {contact=0.3},
      ["BP_Monster_Vessel_Woman_ForDangHui_C"] = {contact=0.3},
      ["BP_Monster_Vessel_Woman_Summon_C"] = {contact=0.3},
      ["BP_Monster_Vessel_Woman_Trash_C"] = {contact=0.3},
    },
    bloodResistances = {
      ["BP_Monster_Vessel_Woman_C"] = {small=1, burst=1, nonMeat=true},
      ["BP_Monster_Vessel_Woman_ForDangHui_C"] = {small=1, burst=1, nonMeat=true},
      ["BP_Monster_Vessel_Woman_Summon_C"] = {small=1, burst=1, nonMeat=true},
      ["BP_Monster_Vessel_Woman_Trash_C"] = {small=1, burst=1, nonMeat=true},
    },
    frostResistances = {
      ["BP_Monster_Vessel_Woman_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_Vessel_Woman_ForDangHui_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_Vessel_Woman_Summon_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_Vessel_Woman_Trash_C"] = {ice=0.3, duration=0.3},
    },
    lightningResistances = {
      ["BP_Monster_Vessel_Woman_C"] = {damage=-0.16},
      ["BP_Monster_Vessel_Woman_ForDangHui_C"] = {damage=-0.16},
      ["BP_Monster_Vessel_Woman_Summon_C"] = {damage=-0.16},
      ["BP_Monster_Vessel_Woman_Trash_C"] = {damage=-0.16},
    },
    poisonResistances = {
      ["BP_Monster_Vessel_Woman_C"] = {damage=1, buildup=1},
      ["BP_Monster_Vessel_Woman_ForDangHui_C"] = {damage=1, buildup=1},
      ["BP_Monster_Vessel_Woman_Summon_C"] = {damage=1, buildup=1},
      ["BP_Monster_Vessel_Woman_Trash_C"] = {damage=1, buildup=1},
    },
    codexIcons = {
      ["BP_Monster_Vessel_Woman_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_Vessel_Woman_w.T_BP_Monster_Vessel_Woman_w",
    },
    remnantClasses = {
      ["/PBZCombatAsset/ActorData/Mobs/020_Vessel_Woman/BP_Monster_Vessel_Woman.BP_Monster_Vessel_Woman_C"] = "“村花姐”",
    },
    trainerRegions = {
      ["BP_Monster_Vessel_Woman_C"] = "LuJiaCun",
    },
    hpBase = 600,
    variantHp = {
      ["BP_Monster_Vessel_Woman_ForDangHui_C"] = 300.0,
      ["BP_Monster_Vessel_Woman_Trash_C"] = 60.0,
    },
    qiBase = 500.0,
    variantQi = {
      ["BP_Monster_Vessel_Woman_ForDangHui_C"] = 250.0,
      ["BP_Monster_Vessel_Woman_Trash_C"] = 400.0,
    },
    pressureBase = 100.0,
    variantPressure = {
      ["BP_Monster_Vessel_Woman_ForDangHui_C"] = 50.0,
    },
    attackBase = 100.0,
    variantAttack = {
      ["BP_Monster_Vessel_Woman_ForDangHui_C"] = 50.0,
    },
    inflictionBase = 1100.0,
    displayAsset = "/HuaShira/Characters/Monster/Vessel/Vessel_Woman/Vessel_Woman.Vessel_Woman",
    idlePose = "/HuaShira/Characters/Monster/Vessel/Vessel_Woman/Anim/Vessel_Woman_Battle_Idle.Vessel_Woman_Battle_Idle",
    moves = {
      { name = "飞扑下拍", kind = "normal", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0, duration = 3.07, impactSeconds = 0.627, pose = {asset="/HuaShira/Characters/Monster/Vessel/Vessel_Woman/Anim/Vessel_Woman_MiddleAttack_03.Vessel_Woman_MiddleAttack_03", start=0.347, impact=0.627, finish=0.887}, shieldImpact = "contact", hitWindows = {0.6268,0.7468} },
      { name = "发疯连拍", kind = "special", mult = 0.6, pressure = 0.6, weight = 100, costShare = 0.2, duration = 3.6, impactSeconds = 0.709, pose = {asset="/HuaShira/Characters/Monster/Vessel/Vessel_Woman/Anim/Vessel_Woman_SpecialAttack_01.Vessel_Woman_SpecialAttack_01", start=0.429, impact=0.709, finish=0.969}, shieldImpact = "contact", hitWindows = {0.7093,0.8293,0.8978,1.0178,1.1240,1.2440,1.2922,1.4122} },
      { name = "前踏左挥", kind = "normal", mult = 0.6, pressure = 0.6, weight = 100, costShare = 0, duration = 2.0, impactSeconds = 0.49, pose = {asset="/HuaShira/Characters/Monster/Vessel/Vessel_Woman/Anim/Vessel_Woman_MiddleAttack_01.Vessel_Woman_MiddleAttack_01", start=0.210, impact=0.490, finish=0.750}, shieldImpact = "contact", hitWindows = {0.4896,0.6096} },
      { name = "前踏右横挥", kind = "normal", mult = 0.6, pressure = 0.6, weight = 100, costShare = 0, duration = 2.42, impactSeconds = 0.512, pose = {asset="/HuaShira/Characters/Monster/Vessel/Vessel_Woman/Anim/Vessel_Woman_MiddleAttack_02.Vessel_Woman_MiddleAttack_02", start=0.232, impact=0.512, finish=0.772}, shieldImpact = "contact", hitWindows = {0.5123,0.6323} },
    },
  },
  ["021_Vessel_Man"] = {
    name = "“憨哥哥”",
    actors = { "BP_Monster_Vessel_Man_C", "BP_Monster_Vessel_Man_Trash_C" },
    capsules = {
      ["BP_Monster_Vessel_Man_C"] = {radius=50, height=96},
      ["BP_Monster_Vessel_Man_Trash_C"] = {radius=50, height=96},
    },
    armorWear = {
      ["BP_Monster_Vessel_Man_C"] = {contact=0.3},
      ["BP_Monster_Vessel_Man_Trash_C"] = {contact=0.3},
    },
    bloodResistances = {
      ["BP_Monster_Vessel_Man_C"] = {small=1, burst=1, nonMeat=true},
      ["BP_Monster_Vessel_Man_Trash_C"] = {small=1, burst=1, nonMeat=true},
    },
    frostResistances = {
      ["BP_Monster_Vessel_Man_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_Vessel_Man_Trash_C"] = {ice=0.3, duration=0.3},
    },
    lightningResistances = {
      ["BP_Monster_Vessel_Man_C"] = {damage=-0.16},
      ["BP_Monster_Vessel_Man_Trash_C"] = {damage=-0.16},
    },
    poisonResistances = {
      ["BP_Monster_Vessel_Man_C"] = {damage=1, buildup=1},
      ["BP_Monster_Vessel_Man_Trash_C"] = {damage=1, buildup=1},
    },
    codexIcons = {
      ["BP_Monster_Vessel_Man_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_Vessel_Man_w.T_BP_Monster_Vessel_Man_w",
    },
    remnantClasses = {
      ["/PBZCombatAsset/ActorData/Mobs/021_Vessel_Man/BP_Monster_Vessel_Man.BP_Monster_Vessel_Man_C"] = "“憨哥哥”",
    },
    trainerRegions = {
      ["BP_Monster_Vessel_Man_C"] = "LuJiaCun",
    },
    hpBase = 700,
    variantHp = {
      ["BP_Monster_Vessel_Man_Trash_C"] = 60.0,
    },
    qiBase = 450.0,
    variantQi = {
      ["BP_Monster_Vessel_Man_Trash_C"] = 400.0,
    },
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 1000.0,
    displayAsset = "/HuaShira/Characters/Monster/Vessel/Vessel_Man/Vessel_Man.Vessel_Man",
    idlePose = "/HuaShira/Characters/Monster/Vessel/Vessel_Man/Anim/Locomotion/Vessel_Man_Battle_Idle.Vessel_Man_Battle_Idle",
    moves = {
      { name = "反手右横挥", kind = "normal", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0, duration = 2.47, impactSeconds = 1.043, pose = {asset="/HuaShira/Characters/Monster/Vessel/Vessel_Man/Anim/Vessel_Man_MiddleAttack_02.Vessel_Man_MiddleAttack_02", start=0.763, impact=1.043, finish=1.303}, shieldImpact = "contact", hitWindows = {1.0434,1.1634} },
      { name = "左横挥", kind = "normal", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0, duration = 3.53, impactSeconds = 1.119, pose = {asset="/HuaShira/Characters/Monster/Vessel/Vessel_Man/Anim/Vessel_Man_MiddleAttack_01.Vessel_Man_MiddleAttack_01", start=0.839, impact=1.119, finish=1.379}, shieldImpact = "contact", hitWindows = {1.1186,1.2386} },
      { name = "缓慢左手下拍", kind = "normal", mult = 0.6, pressure = 0.6, weight = 100, costShare = 0, duration = 1.8, impactSeconds = 0.995, pose = {asset="/HuaShira/Characters/Monster/Vessel/Vessel_Man/Anim/Vessel_Man_LightAttack_02.Vessel_Man_LightAttack_02", start=0.715, impact=0.995, finish=1.255}, shieldImpact = "contact", hitWindows = {0.9948,1.0948} },
      { name = "蓄力左挥", kind = "normal", mult = 0.6, pressure = 0.6, weight = 100, costShare = 0, duration = 3.6, impactSeconds = 1.413, pose = {asset="/HuaShira/Characters/Monster/Vessel/Vessel_Man/Anim/Vessel_Man_HeavyAttack.Vessel_Man_HeavyAttack", start=1.133, impact=1.413, finish=1.673}, shieldImpact = "contact", hitWindows = {1.4133,1.5333} },
    },
  },
  ["022_Vessel_Elder"] = {
    name = "“和事佬” / “村中长老”",
    actors = { "BP_Monster_Vessel_Elder_C", "BP_Monster_Vessel_Elder_LaoZhangGui_C", "BP_Monster_Vessel_Elder_Poison_C", "BP_Monster_Vessel_Elder_Summon_C", "BP_Monster_Vessel_Elder_Trash_C" },
    capsules = {
      ["BP_Monster_Vessel_Elder_C"] = {radius=35, height=96},
      ["BP_Monster_Vessel_Elder_LaoZhangGui_C"] = {radius=35, height=96},
      ["BP_Monster_Vessel_Elder_Poison_C"] = {radius=35, height=96},
      ["BP_Monster_Vessel_Elder_Summon_C"] = {radius=35, height=96},
      ["BP_Monster_Vessel_Elder_Trash_C"] = {radius=35, height=96},
    },
    armorWear = {
      ["BP_Monster_Vessel_Elder_C"] = {contact=0.2},
      ["BP_Monster_Vessel_Elder_LaoZhangGui_C"] = {contact=0.2},
      ["BP_Monster_Vessel_Elder_Poison_C"] = {contact=0.2},
      ["BP_Monster_Vessel_Elder_Summon_C"] = {contact=0.2},
      ["BP_Monster_Vessel_Elder_Trash_C"] = {contact=0.2},
    },
    bloodResistances = {
      ["BP_Monster_Vessel_Elder_C"] = {small=1, burst=1, nonMeat=true},
      ["BP_Monster_Vessel_Elder_LaoZhangGui_C"] = {small=1, burst=1, nonMeat=true},
      ["BP_Monster_Vessel_Elder_Poison_C"] = {small=1, burst=1, nonMeat=true},
      ["BP_Monster_Vessel_Elder_Summon_C"] = {small=1, burst=1, nonMeat=true},
      ["BP_Monster_Vessel_Elder_Trash_C"] = {small=1, burst=1, nonMeat=true},
    },
    frostResistances = {
      ["BP_Monster_Vessel_Elder_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_Vessel_Elder_LaoZhangGui_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_Vessel_Elder_Poison_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_Vessel_Elder_Summon_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_Vessel_Elder_Trash_C"] = {ice=0.3, duration=0.3},
    },
    lightningResistances = {
      ["BP_Monster_Vessel_Elder_C"] = {damage=-0.16},
      ["BP_Monster_Vessel_Elder_LaoZhangGui_C"] = {damage=-0.16},
      ["BP_Monster_Vessel_Elder_Poison_C"] = {damage=-0.16},
      ["BP_Monster_Vessel_Elder_Summon_C"] = {damage=-0.16},
      ["BP_Monster_Vessel_Elder_Trash_C"] = {damage=-0.16},
    },
    poisonResistances = {
      ["BP_Monster_Vessel_Elder_C"] = {damage=1, buildup=1},
      ["BP_Monster_Vessel_Elder_LaoZhangGui_C"] = {damage=1, buildup=1},
      ["BP_Monster_Vessel_Elder_Poison_C"] = {damage=1, buildup=1},
      ["BP_Monster_Vessel_Elder_Summon_C"] = {damage=1, buildup=1},
      ["BP_Monster_Vessel_Elder_Trash_C"] = {damage=1, buildup=1},
    },
    codexNames = {
      ["BP_Monster_Vessel_Elder_C"] = "“和事佬”",
      ["BP_Monster_Vessel_Elder_Poison_C"] = "“村中长老”",
    },
    codexIcons = {
      ["BP_Monster_Vessel_Elder_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_Vessel_Elder_w.T_BP_Monster_Vessel_Elder_w",
      ["BP_Monster_Vessel_Elder_Poison_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_Vessel_Elder_Poison_w.T_BP_Monster_Vessel_Elder_Poison_w",
    },
    remnantClasses = {
      ["/PBZCombatAsset/ActorData/Mobs/022_Vessel_Elder/BP_Monster_Vessel_Elder.BP_Monster_Vessel_Elder_C"] = "“和事佬”",
      ["/PBZCombatAsset/ActorData/Mobs/022_Vessel_Elder/BP_Monster_Vessel_Elder_Poison.BP_Monster_Vessel_Elder_Poison_C"] = "“村中长老”",
    },
    trainerRegions = {
      ["BP_Monster_Vessel_Elder_C"] = "LuJiaCun",
      ["BP_Monster_Vessel_Elder_Poison_C"] = "LuJiaCun",
    },
    hpBase = 600,
    variantHp = {
      ["BP_Monster_Vessel_Elder_LaoZhangGui_C"] = 1300.0,
      ["BP_Monster_Vessel_Elder_Poison_C"] = 1300.0,
      ["BP_Monster_Vessel_Elder_Trash_C"] = 60.0,
    },
    qiBase = 500.0,
    variantQi = {
      ["BP_Monster_Vessel_Elder_LaoZhangGui_C"] = 800.0,
      ["BP_Monster_Vessel_Elder_Poison_C"] = 800.0,
      ["BP_Monster_Vessel_Elder_Trash_C"] = 400.0,
    },
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 1000.0,
    displayAsset = "/HuaShira/Characters/Monster/Vessel/Vessel_Elder/Vessel_Elder.Vessel_Elder",
    idlePose = "/HuaShira/Characters/Monster/Vessel/Vessel_Elder/Anim/Vessel_Elder_Idle.Vessel_Elder_Idle",
    moves = {
      { name = "特殊攻击 头砸", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 2.78, impactSeconds = 0.804, pose = {asset="/HuaShira/Characters/Monster/Vessel/Vessel_Elder/Anim/Vessel_Elder_LightAttack_03.Vessel_Elder_LightAttack_03", start=0.524, impact=0.804, finish=1.064}, shieldImpact = "contact", hitWindows = {0.8037,0.9176} },
      { name = "攻击1", kind = "normal", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0, duration = 2.05, impactSeconds = 0.398, pose = {asset="/HuaShira/Characters/Monster/Vessel/Vessel_Elder/Anim/Vessel_Elder_MiddleAttack_01.Vessel_Elder_MiddleAttack_01", start=0.118, impact=0.398, finish=0.658}, shieldImpact = "contact", hitWindows = {0.3983,0.5183} },
      { name = "攻击5", kind = "normal", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0, duration = 2.3, impactSeconds = 0.49, pose = {asset="/HuaShira/Characters/Monster/Vessel/Vessel_Elder/Anim/Vessel_Elder_MiddleAttack_03.Vessel_Elder_MiddleAttack_03", start=0.210, impact=0.490, finish=0.750}, shieldImpact = "contact", hitWindows = {0.4901,0.6101} },
      { name = "攻击2", kind = "normal", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0, duration = 2.84, impactSeconds = 0.448, pose = {asset="/HuaShira/Characters/Monster/Vessel/Vessel_Elder/Anim/Vessel_Elder_MiddleAttack_02.Vessel_Elder_MiddleAttack_02", start=0.168, impact=0.448, finish=0.708}, shieldImpact = "contact", hitWindows = {0.4482,0.5682} },
    },
  },
  ["023_Vessel_Child"] = {
    name = "“机灵鬼”",
    actors = { "BP_Monster_Vessel_Child_C" },
    capsules = {
      ["BP_Monster_Vessel_Child_C"] = {radius=43.0395, height=76.9693},
    },
    armorWear = {
      ["BP_Monster_Vessel_Child_C"] = {contact=0.3},
    },
    bloodResistances = {
      ["BP_Monster_Vessel_Child_C"] = {small=1, burst=1},
    },
    frostResistances = {
      ["BP_Monster_Vessel_Child_C"] = {ice=1, duration=1},
    },
    lightningResistances = {
      ["BP_Monster_Vessel_Child_C"] = {damage=1},
    },
    poisonResistances = {
      ["BP_Monster_Vessel_Child_C"] = {damage=1, buildup=1},
    },
    codexIcons = {
      ["BP_Monster_Vessel_Child_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_Vessel_Child_w.T_BP_Monster_Vessel_Child_w",
    },
    remnantClasses = {
      ["/PBZCombatAsset/ActorData/Mobs/023_Vessel_Child/BP_Monster_Vessel_Child.BP_Monster_Vessel_Child_C"] = "“机灵鬼”",
    },
    trainerRegions = {
      ["BP_Monster_Vessel_Child_C"] = "FuJiZhiLin",
    },
    hpBase = 500,
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 1000.0,
    displayAsset = "/HuaShira/Characters/Monster/Vessel/Vessel_Child/Vessel_Child.Vessel_Child",
    idlePose = "/HuaShira/Characters/Monster/Vessel/Vessel_Child/Anim/Vessel_Child_Battle_Idle.Vessel_Child_Battle_Idle",
    moves = {
      { name = "技能突进", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 2.97, impactSeconds = 0.673, pose = {asset="/HuaShira/Characters/Monster/Vessel/Vessel_Child/Anim/Vessel_Child_Skill_02_PlaceHolder.Vessel_Child_Skill_02_PlaceHolder", start=0.393, impact=0.673, finish=0.933}, shieldImpact = "contact", travelCm = 89.76, hitWindows = {0.0000,2.9667} },
    },
  },
  ["024_Vessel_Giant"] = {
    name = "“大娘亲”",
    actors = { "BP_Monster_Vessel_Giant_C", "BP_Monster_Vessel_Giant_ForDangHui_C", "BP_Monster_Vessel_Giant_Summon_C" },
    capsules = {
      ["BP_Monster_Vessel_Giant_C"] = {radius=56.4716, height=155.055},
      ["BP_Monster_Vessel_Giant_ForDangHui_C"] = {radius=56.4716, height=155.055},
      ["BP_Monster_Vessel_Giant_Summon_C"] = {radius=56.4716, height=155.055},
    },
    armorWear = {
      ["BP_Monster_Vessel_Giant_C"] = {contact=0.3},
      ["BP_Monster_Vessel_Giant_ForDangHui_C"] = {contact=0.3},
      ["BP_Monster_Vessel_Giant_Summon_C"] = {contact=0.3},
    },
    bloodResistances = {
      ["BP_Monster_Vessel_Giant_C"] = {small=1, burst=1},
      ["BP_Monster_Vessel_Giant_ForDangHui_C"] = {small=1, burst=1},
      ["BP_Monster_Vessel_Giant_Summon_C"] = {small=1, burst=1},
    },
    frostResistances = {
      ["BP_Monster_Vessel_Giant_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_Vessel_Giant_ForDangHui_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_Vessel_Giant_Summon_C"] = {ice=0.3, duration=0.3},
    },
    lightningResistances = {
      ["BP_Monster_Vessel_Giant_C"] = {damage=-0.16},
      ["BP_Monster_Vessel_Giant_ForDangHui_C"] = {damage=-0.16},
      ["BP_Monster_Vessel_Giant_Summon_C"] = {damage=-0.16},
    },
    poisonResistances = {
      ["BP_Monster_Vessel_Giant_C"] = {damage=1, buildup=1},
      ["BP_Monster_Vessel_Giant_ForDangHui_C"] = {damage=1, buildup=1},
      ["BP_Monster_Vessel_Giant_Summon_C"] = {damage=1, buildup=1},
    },
    codexIcons = {
      ["BP_Monster_Vessel_Giant_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_Vessel_Giant_w.T_BP_Monster_Vessel_Giant_w",
    },
    remnantClasses = {
      ["/PBZCombatAsset/ActorData/Mobs/024_Vessel_Giant/BP_Monster_Vessel_Giant.BP_Monster_Vessel_Giant_C"] = "“大娘亲”",
    },
    trainerRegions = {
      ["BP_Monster_Vessel_Giant_C"] = "LuJiaCun",
    },
    hpBase = 2500,
    variantHp = {
      ["BP_Monster_Vessel_Giant_ForDangHui_C"] = 1100.0,
    },
    qiBase = 1100.0,
    variantQi = {
      ["BP_Monster_Vessel_Giant_ForDangHui_C"] = 800.0,
    },
    pressureBase = 100.0,
    variantPressure = {
      ["BP_Monster_Vessel_Giant_ForDangHui_C"] = 40.0,
    },
    attackBase = 100.0,
    variantAttack = {
      ["BP_Monster_Vessel_Giant_ForDangHui_C"] = 40.0,
    },
    inflictionBase = 1000.0,
    displayAsset = "/HuaShira/Characters/Monster/Vessel/Vessel_Giant/SkinParts/VesselGiant_Body.VesselGiant_Body",
    idlePose = "/HuaShira/Characters/Monster/Vessel/Vessel_Giant/Anim/Vessel_Giant_Battle_Idle.Vessel_Giant_Battle_Idle",
    moves = {
      { name = "特殊攻击中段-踏地连段3", kind = "normal", mult = 1.5, pressure = 1.5, weight = 100, costShare = 0, duration = 3.57, impactSeconds = 1.657, pose = {asset="/HuaShira/Characters/Monster/Vessel/Vessel_Giant/Anim/Vessel_Giant_MiddleAttack_03.Vessel_Giant_MiddleAttack_03", start=1.377, impact=1.657, finish=1.917}, shieldImpact = "contact", hitWindows = {1.6572,1.6772} },
      { name = "特殊攻击中段-踏地连段1", kind = "special", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0.4, duration = 6.9, impactSeconds = 1.377, pose = {asset="/HuaShira/Characters/Monster/Vessel/Vessel_Giant/Anim/Vessel_Giant_SpecialAttack_01.Vessel_Giant_SpecialAttack_01", start=1.097, impact=1.377, finish=1.637}, shieldImpact = "contact", hitWindows = {1.3769,1.5269,3.3394,3.4894,4.3082,4.3282} },
      { name = "踏地蓝眼", kind = "normal", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0, duration = 2.6, impactSeconds = 1.747, pose = {asset="/HuaShira/Characters/Monster/Vessel/Vessel_Giant/Anim/Vessel_Giant_SpecialAttack_02.Vessel_Giant_SpecialAttack_02", start=1.467, impact=1.747, finish=2.007}, shieldImpact = "contact", hitWindows = {1.7467,1.8021} },
      { name = "特殊攻击 蓄力攻击3", kind = "normal", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0, duration = 4.0, impactSeconds = 1.313, pose = {asset="/HuaShira/Characters/Monster/Vessel/Vessel_Giant/Anim/Vessel_Giant_HeavyAttack_03.Vessel_Giant_HeavyAttack_03", start=1.033, impact=1.313, finish=1.573}, shieldImpact = "contact", hitWindows = {1.3132,1.4332} },
    },
  },
  ["025_FemaleThug"] = {
    name = "巨刃疯妇 / 飞刀疯妇 / 腐坏疯妇 / 疯妇 / 纵火疯妇 / 戎装疯妇 / 双镐疯妇",
    actors = { "BP_Monster_FemaleThug_BigKnife_C", "BP_Monster_FemaleThug_Dart_C", "BP_Monster_FemaleThug_Fuhuai_C", "BP_Monster_FemaleThug_Hoe_C", "BP_Monster_FemaleThug_Molotov_C", "BP_Monster_FemaleThug_RongZhuang_C", "BP_Monster_FemaleThug_TwinHoe_C" },
    capsules = {
      ["BP_Monster_FemaleThug_BigKnife_C"] = {radius=50, height=96},
      ["BP_Monster_FemaleThug_Dart_C"] = {radius=50, height=96},
      ["BP_Monster_FemaleThug_Hoe_C"] = {radius=50, height=96},
      ["BP_Monster_FemaleThug_Molotov_C"] = {radius=50, height=96},
      ["BP_Monster_FemaleThug_TwinHoe_C"] = {radius=50, height=96},
    },
    armorWear = {
      ["BP_Monster_FemaleThug_BigKnife_C"] = {contact=3},
      ["BP_Monster_FemaleThug_Dart_C"] = {contact=0.2},
      ["BP_Monster_FemaleThug_Fuhuai_C"] = {contact=3},
      ["BP_Monster_FemaleThug_Hoe_C"] = {contact=0.3},
      ["BP_Monster_FemaleThug_Molotov_C"] = {contact=0.2},
      ["BP_Monster_FemaleThug_RongZhuang_C"] = {contact=0.2},
      ["BP_Monster_FemaleThug_TwinHoe_C"] = {contact=0.3},
    },
    frostResistances = {
      ["BP_Monster_FemaleThug_BigKnife_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_FemaleThug_Dart_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_FemaleThug_Fuhuai_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_FemaleThug_Hoe_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_FemaleThug_Molotov_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_FemaleThug_RongZhuang_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_FemaleThug_TwinHoe_C"] = {ice=-0.16, duration=-0.16},
    },
    poisonResistances = {
      ["BP_Monster_FemaleThug_BigKnife_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_FemaleThug_Dart_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_FemaleThug_Fuhuai_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_FemaleThug_Hoe_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_FemaleThug_Molotov_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_FemaleThug_RongZhuang_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_FemaleThug_TwinHoe_C"] = {damage=-0.16, buildup=-0.16},
    },
    codexNames = {
      ["BP_Monster_FemaleThug_BigKnife_C"] = "巨刃疯妇",
      ["BP_Monster_FemaleThug_Dart_C"] = "飞刀疯妇",
      ["BP_Monster_FemaleThug_Fuhuai_C"] = "腐坏疯妇",
      ["BP_Monster_FemaleThug_Hoe_C"] = "疯妇",
      ["BP_Monster_FemaleThug_Molotov_C"] = "纵火疯妇",
      ["BP_Monster_FemaleThug_RongZhuang_C"] = "戎装疯妇",
      ["BP_Monster_FemaleThug_TwinHoe_C"] = "双镐疯妇",
    },
    codexIcons = {
      ["BP_Monster_FemaleThug_BigKnife_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_FemaleThug_BigKnife_w.T_BP_Monster_FemaleThug_BigKnife_w",
      ["BP_Monster_FemaleThug_Dart_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_FemaleThug_Dart_w.T_BP_Monster_FemaleThug_Dart_w",
      ["BP_Monster_FemaleThug_Fuhuai_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_FemaleThug_Fuhuai_w.T_BP_Monster_FemaleThug_Fuhuai_w",
      ["BP_Monster_FemaleThug_Hoe_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_FemaleThug_Hoe_w.T_BP_Monster_FemaleThug_Hoe_w",
      ["BP_Monster_FemaleThug_Molotov_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_FemaleThug_Molotov_w.T_BP_Monster_FemaleThug_Molotov_w",
      ["BP_Monster_FemaleThug_RongZhuang_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_FemaleThug_RongZhuang_w.T_BP_Monster_FemaleThug_RongZhuang_w",
      ["BP_Monster_FemaleThug_TwinHoe_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_FemaleThug_TwinHoe_w.T_BP_Monster_FemaleThug_TwinHoe_w",
    },
    remnantClasses = {
      ["/PBZCombatAsset/ActorData/Mobs/025_FemaleThug/BP_Monster_FemaleThug_BigKnife.BP_Monster_FemaleThug_BigKnife_C"] = "巨刃疯妇",
      ["/PBZCombatAsset/ActorData/Mobs/025_FemaleThug/BP_Monster_FemaleThug_Dart.BP_Monster_FemaleThug_Dart_C"] = "飞刀疯妇",
      ["/PBZCombatAsset/ActorData/Mobs/025_FemaleThug/BP_Monster_FemaleThug_Fuhuai.BP_Monster_FemaleThug_Fuhuai_C"] = "腐坏疯妇",
      ["/PBZCombatAsset/ActorData/Mobs/025_FemaleThug/BP_Monster_FemaleThug_Hoe.BP_Monster_FemaleThug_Hoe_C"] = "疯妇",
      ["/PBZCombatAsset/ActorData/Mobs/025_FemaleThug/BP_Monster_FemaleThug_Molotov.BP_Monster_FemaleThug_Molotov_C"] = "纵火疯妇",
      ["/PBZCombatAsset/ActorData/Mobs/025_FemaleThug/BP_Monster_FemaleThug_RongZhuang.BP_Monster_FemaleThug_RongZhuang_C"] = "戎装疯妇",
      ["/PBZCombatAsset/ActorData/Mobs/025_FemaleThug/BP_Monster_FemaleThug_TwinHoe.BP_Monster_FemaleThug_TwinHoe_C"] = "双镐疯妇",
    },
    trainerRegions = {
      ["BP_Monster_FemaleThug_BigKnife_C"] = "PangZhen",
      ["BP_Monster_FemaleThug_Dart_C"] = "FuJiZhiLin",
      ["BP_Monster_FemaleThug_Fuhuai_C"] = "FuJiZhiLin",
      ["BP_Monster_FemaleThug_Hoe_C"] = "XiGu",
      ["BP_Monster_FemaleThug_Molotov_C"] = "XiGu",
      ["BP_Monster_FemaleThug_RongZhuang_C"] = "ZhengDaoDaYing",
      ["BP_Monster_FemaleThug_TwinHoe_C"] = "XiGu",
    },
    hpBase = 425,
    variantHp = {
      ["BP_Monster_FemaleThug_TwinHoe_C"] = 1700.0,
    },
    qiBase = 800.0,
    variantQi = {
      ["BP_Monster_FemaleThug_Dart_C"] = 300.0,
      ["BP_Monster_FemaleThug_Fuhuai_C"] = 425.0,
      ["BP_Monster_FemaleThug_Hoe_C"] = 425.0,
      ["BP_Monster_FemaleThug_Molotov_C"] = 300.0,
      ["BP_Monster_FemaleThug_TwinHoe_C"] = 1100.0,
    },
    pressureBase = 200.0,
    variantPressure = {
      ["BP_Monster_FemaleThug_Dart_C"] = 100.0,
      ["BP_Monster_FemaleThug_Fuhuai_C"] = 100.0,
      ["BP_Monster_FemaleThug_Hoe_C"] = 100.0,
      ["BP_Monster_FemaleThug_Molotov_C"] = 100.0,
      ["BP_Monster_FemaleThug_RongZhuang_C"] = 100.0,
      ["BP_Monster_FemaleThug_TwinHoe_C"] = 100.0,
    },
    attackBase = 200.0,
    variantAttack = {
      ["BP_Monster_FemaleThug_Dart_C"] = 100.0,
      ["BP_Monster_FemaleThug_Fuhuai_C"] = 100.0,
      ["BP_Monster_FemaleThug_Hoe_C"] = 100.0,
      ["BP_Monster_FemaleThug_Molotov_C"] = 100.0,
      ["BP_Monster_FemaleThug_RongZhuang_C"] = 100.0,
      ["BP_Monster_FemaleThug_TwinHoe_C"] = 100.0,
    },
    inflictionBase = 1000.0,
    variantInfliction = {
      ["BP_Monster_FemaleThug_Molotov_C"] = 100.0,
      ["BP_Monster_FemaleThug_TwinHoe_C"] = 0,
    },
    displayAsset = "/HuaShira/Characters/Monster/FemaleThug/FemaleThug.FemaleThug",
    appearance = { materials={ [0]="/Game/PBZContent/Characters/Monster/FemaleThug/Material/MI_Monster_FemaleThug_Red_Body.MI_Monster_FemaleThug_Red_Body", [1]="/Game/PBZContent/Characters/Monster/FemaleThug/Material/MI_Monster_FemaleThug_Red_Cloth.MI_Monster_FemaleThug_Red_Cloth", [2]="/Game/PBZContent/Characters/Monster/FemaleThug/Material/MI_Monster_FemaleThug_Red_Cloth.MI_Monster_FemaleThug_Red_Cloth", [3]="/Game/PBZContent/Characters/Monster/FemaleThug/Material/MI_Monster_FemaleThug_Red_Cloth.MI_Monster_FemaleThug_Red_Cloth" } },
    idlePose = "/HuaShira/Characters/Monster/FemaleThug/Anim/DaCaiDao/FemaleThug_DaCaiDao_Battle_Idle.FemaleThug_DaCaiDao_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/Monster/FemaleThug/Weapon/FemaleThug_Weapon_DaCaiDao.FemaleThug_Weapon_DaCaiDao", parent="body", socket="weapon_r_Socket" },
      },
      {
      },
      {
        { name="weapon_r_Socket", asset="/HuaShira/Weapon/Monster/Halberd/FemaleThug_Weapon_Halberd.FemaleThug_Weapon_Halberd", parent="body", socket="weapon_r_Socket", location={ X=0, Y=0, Z=10 } },
      },
      {
        { name="weapon_r_Socket", asset="/HuaShira/Weapon/Monster/Hoe/FemaleThug_Hoe.FemaleThug_Hoe", parent="body", socket="weapon_r_Socket", location={ X=-5.109911e-09, Y=2.898651e-07, Z=16.33198 } },
      },
      {
        { name="weapon_r_Socket", asset="/HuaShira/Weapon/Monster/Halberd/FemaleThug_Weapon_Spear.FemaleThug_Weapon_Spear", parent="body", socket="weapon_r_Socket", location={ X=0, Y=0, Z=10 }, scale3D={ X=1, Y=1, Z=1.3 } },
      },
      {
        { name="weapon_r_Socket", asset="/HuaShira/Weapon/Monster/Hoe/FemaleThug_Weapon_DoubleHoe.FemaleThug_Weapon_DoubleHoe", parent="body", socket="weapon_r_Socket" },
        { name="weapon_l_Socket", asset="/HuaShira/Weapon/Monster/Hoe/FemaleThug_Weapon_DoubleHoe.FemaleThug_Weapon_DoubleHoe", parent="body", socket="weapon_l_Socket" },
      },
    },
    weaponSet = 1,
    variantWeaponSet = {
      ["BP_Monster_FemaleThug_Dart_C"] = 2,
      ["BP_Monster_FemaleThug_Fuhuai_C"] = 3,
      ["BP_Monster_FemaleThug_Hoe_C"] = 4,
      ["BP_Monster_FemaleThug_Molotov_C"] = 2,
      ["BP_Monster_FemaleThug_RongZhuang_C"] = 5,
      ["BP_Monster_FemaleThug_TwinHoe_C"] = 6,
    },
    variants = {
      ["BP_Monster_FemaleThug_Dart_C"] = {
        idlePose = "/HuaShira/Characters/Monster/FemaleThug/Anim/Dart/YanYan_Battle_Idle.YanYan_Battle_Idle",
        moves = {
          { name = "飞镖 · 特殊 · 01", kind = "normal", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0, duration = 2.2, impactSeconds = 0.069, pose = {asset="/HuaShira/Characters/Monster/FemaleThug/Anim/Dart/YanYan_LightAttack.YanYan_LightAttack", start=0.000, impact=0.069, finish=0.329}, shieldImpact = "projectile", travelCm = 14.4, hitWindows = {0.0692,0.5615} },
          { name = "GA FemaleThug Dart Special 02 红眼", kind = "normal", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0, duration = 2.9, impactSeconds = 1.451, pose = {asset="/HuaShira/Characters/Monster/FemaleThug/Anim/Dart/YanYan_SpecialAttack_08.YanYan_SpecialAttack_08", start=1.171, impact=1.451, finish=1.711}, shieldImpact = "projectile", travelCm = 262.24, hitWindows = {1.4513,1.9436,2.0009,2.0343} },
        },
      },
      ["BP_Monster_FemaleThug_Fuhuai_C"] = {
        displayAsset = "/HuaShira/Characters/Monster/FemaleThug/FemaleThug_FuHuai.FemaleThug_FuHuai",
        displayParts = {
        },
        idlePose = "/HuaShira/Characters/Monster/FemaleThug/Anim/FemaleThug_FuHuai/FemaleThug_FuHuai_Battle_Idle.FemaleThug_FuHuai_Battle_Idle",
        moves = {
          { name = "下劈-蓝眼", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 4.3, impactSeconds = 1.005, pose = {asset="/HuaShira/Characters/Monster/FemaleThug/Anim/FemaleThug_FuHuai/FemaleThug_FuHuai_SpecialAttack_03.FemaleThug_FuHuai_SpecialAttack_03", start=0.725, impact=1.005, finish=1.265}, shieldImpact = "contact", travelCm = 35.36, hitWindows = {1.0046,1.1546} },
          { name = "快前走2连", kind = "special", mult = 0.6, pressure = 0.6, weight = 100, costShare = 0.3, duration = 3.4, impactSeconds = 0.545, pose = {asset="/HuaShira/Characters/Monster/FemaleThug/Anim/FemaleThug_FuHuai/FemaleThug_FuHuai_SpecialAttack_02.FemaleThug_FuHuai_SpecialAttack_02", start=0.265, impact=0.545, finish=0.805}, shieldImpact = "contact", travelCm = 26.88, hitWindows = {0.5447,0.6947,0.9872,1.1372} },
          { name = "推后右挥", kind = "special", mult = 0.5, pressure = 0.5, weight = 100, costShare = 0.4, duration = 4.67, impactSeconds = 1.03, pose = {asset="/HuaShira/Characters/Monster/FemaleThug/Anim/FemaleThug_RongZhuang/FemaleThug_RongZhuang_SpecialAttack_03.FemaleThug_RongZhuang_SpecialAttack_03", start=0.750, impact=1.030, finish=1.290}, shieldImpact = "contact", travelCm = 25.23, hitWindows = {1.0299,1.1299,2.1803,2.2803} },
          { name = "慢左挥", kind = "normal", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0, duration = 4.83, impactSeconds = 1.092, pose = {asset="/HuaShira/Characters/Monster/FemaleThug/Anim/FemaleThug_FuHuai/FemaleThug_FuHuai_MiddleAttack.FemaleThug_FuHuai_MiddleAttack", start=0.812, impact=1.092, finish=1.352}, shieldImpact = "contact", travelCm = 17.62, hitWindows = {1.0917,1.2917} },
        },
      },
      ["BP_Monster_FemaleThug_Hoe_C"] = {
        idlePose = "/HuaShira/Characters/Monster/FemaleThug/Anim/Hoe/FemaleThug_Hoe_Battle_Idle.FemaleThug_Hoe_Battle_Idle",
        moves = {
          { name = "前冲挥击", kind = "normal", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0, duration = 3.93, impactSeconds = 1.765, pose = {asset="/HuaShira/Characters/Monster/FemaleThug/Anim/Hoe/FemaleThug_Hoe_Melee_02.FemaleThug_Hoe_Melee_02", start=2.055, impact=2.335, finish=2.595}, shieldImpact = "contact", travelCm = 23.41, hitWindows = {1.7646,1.9146} },
          { name = "往上挥", kind = "special", mult = 0.7, pressure = 0.7, weight = 100, costShare = 0.3, duration = 2.92, impactSeconds = 0.765, pose = {asset="/HuaShira/Characters/Monster/FemaleThug/Anim/Hoe/FemaleThug_Hoe_Melee_01_B.FemaleThug_Hoe_Melee_01_B", start=0.485, impact=0.765, finish=1.025}, shieldImpact = "contact", travelCm = 14.18, hitWindows = {0.7652,0.9352} },
          { name = "下砸", kind = "normal", mult = 0.7, pressure = 0.7, weight = 100, costShare = 0, duration = 2.17, impactSeconds = 0.805, pose = {asset="/HuaShira/Characters/Monster/FemaleThug/Anim/Hoe/FemaleThug_Hoe_Melee_01_A.FemaleThug_Hoe_Melee_01_A", start=1.925, impact=2.205, finish=2.465}, shieldImpact = "contact", travelCm = 30.98, hitWindows = {0.8049,0.9049} },
        },
      },
      ["BP_Monster_FemaleThug_Molotov_C"] = {
        idlePose = "/HuaShira/Characters/Monster/FemaleThug/Anim/Dart/YanYan_Battle_Idle.YanYan_Battle_Idle",
        moves = {
          { name = "投掷 · 燃烧瓶 · 远程攻击 · 01", kind = "normal", mult = 0.0, pressure = 0.5, weight = 100, costShare = 0, duration = 3.95, impactSeconds = 0, pose = {asset="/HuaShira/Characters/Monster/FemaleThug/Anim/Molotov/FemaleThug_Throw_Molotov_RangeAttack_01.FemaleThug_Throw_Molotov_RangeAttack_01", start=0.000, impact=0.000, finish=0.260}, fire = 1.0, shieldImpact = "projectile", travelCm = 84.71, hitWindows = {0.0000,1.3938} },
        },
      },
      ["BP_Monster_FemaleThug_RongZhuang_C"] = {
        displayAsset = "/HuaShira/Characters/Monster/FemaleThug/FemaleThug_RongZhuang.FemaleThug_RongZhuang",
        displayParts = {
        },
        idlePose = "/HuaShira/Characters/Monster/FemaleThug/Anim/FemaleThug_RongZhuang/FemaleThug_RongZhuang_Battle_Idle.FemaleThug_RongZhuang_Battle_Idle",
        moves = {
          { name = "红眼戳", kind = "normal", mult = 1.1, pressure = 1.1, weight = 100, costShare = 0, duration = 3.03, impactSeconds = 0.927, pose = {asset="/HuaShira/Characters/Monster/FemaleThug/Anim/FemaleThug_RongZhuang/FemaleThug_RongZhuang_LightAttack.FemaleThug_RongZhuang_LightAttack", start=0.647, impact=0.927, finish=1.187}, shieldImpact = "contact", hitWindows = {0.9267,1.0933} },
          { name = "特殊攻击二戳", kind = "special", mult = 0.7, pressure = 0.7, weight = 100, costShare = 0.2, duration = 4.5, impactSeconds = 0.932, pose = {asset="/HuaShira/Characters/Monster/FemaleThug/Anim/FemaleThug_RongZhuang/FemaleThug_RongZhuang_SpecialAttack_02.FemaleThug_RongZhuang_SpecialAttack_02", start=0.652, impact=0.932, finish=1.192}, shieldImpact = "contact", hitWindows = {0.9318,1.0232,1.8125,1.9125} },
          { name = "推开再砍", kind = "special", mult = 0.5, pressure = 0.5, weight = 100, costShare = 0.4, duration = 4.67, impactSeconds = 1.034, pose = {asset="/HuaShira/Characters/Monster/FemaleThug/Anim/FemaleThug_RongZhuang/FemaleThug_RongZhuang_SpecialAttack_03.FemaleThug_RongZhuang_SpecialAttack_03", start=0.754, impact=1.034, finish=1.294}, shieldImpact = "contact", hitWindows = {1.0344,1.3102,2.1876,2.3449} },
          { name = "戳1", kind = "normal", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0, duration = 3.03, impactSeconds = 0.876, pose = {asset="/HuaShira/Characters/Monster/FemaleThug/Anim/FemaleThug_RongZhuang/FemaleThug_RongZhuang_LightAttack.FemaleThug_RongZhuang_LightAttack", start=0.596, impact=0.876, finish=1.136}, shieldImpact = "contact", hitWindows = {0.8760,1.0568} },
        },
      },
      ["BP_Monster_FemaleThug_TwinHoe_C"] = {
        displayAsset = "/HuaShira/Characters/Monster/FemaleThug/FemaleThug_RongZhuang.FemaleThug_RongZhuang",
        displayParts = {
        },
        idlePose = "/HuaShira/Characters/Monster/FemaleThug/Anim/Double/FemaleThug_Double_Battle_Idle.FemaleThug_Double_Battle_Idle",
        moves = {
          { name = "3连-蓝眼", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 5.33, impactSeconds = 0.86, pose = {asset="/HuaShira/Characters/Monster/FemaleThug/Anim/Double/FemaleThug_Double_Attack_02.FemaleThug_Double_Attack_02", start=1.241, impact=1.521, finish=2.752}, shieldImpact = "contact", travelCm = 43.82, hitWindows = {0.8600,1.0063,1.0230,1.1577,1.7410,1.9219}, contacts = {{impactSeconds=1.023, poseTime=1.667, mult=1.0, pressure=1, travelCm=47.3}, {impactSeconds=1.741, poseTime=2.492, mult=1.0, pressure=1, travelCm=65.85}} },
          { name = "二连砸", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 3.87, impactSeconds = 0.945, pose = {asset="/HuaShira/Characters/Monster/FemaleThug/Anim/Double/FemaleThug_Double_Attack_05.FemaleThug_Double_Attack_05", start=1.365, impact=1.645, finish=1.905}, shieldImpact = "contact", travelCm = 15.44, hitWindows = {0.9446,1.0246,1.6681,1.7833} },
          { name = "跑打8连击", kind = "special", mult = 0.6, pressure = 0.6, weight = 100, costShare = 0.3, duration = 5.83, impactSeconds = 0.841, pose = {asset="/HuaShira/Characters/Monster/FemaleThug/Anim/Double/FemaleThug_Double_Attack_01.FemaleThug_Double_Attack_01", start=0.638, impact=0.918, finish=2.867}, shieldImpact = "contact", travelCm = 43.59, hitWindows = {0.8410,0.9848,1.0940,1.2174,1.3820,1.5194,1.6970,1.8180,1.9800,2.1256,2.3020,2.4115,2.5960,2.7231,2.8420,2.9673}, contacts = {{impactSeconds=1.094, poseTime=1.155, mult=0.6, pressure=0.6, travelCm=53.07}, {impactSeconds=1.382, poseTime=1.387, mult=0.6, pressure=0.6, travelCm=119.79}, {impactSeconds=1.697, poseTime=1.625, mult=0.6, pressure=0.6, travelCm=190.47}, {impactSeconds=1.980, poseTime=1.898, mult=0.6, pressure=0.6, travelCm=288.48}, {impactSeconds=2.302, poseTime=2.141, mult=0.6, pressure=0.6, travelCm=383.39}, {impactSeconds=2.596, poseTime=2.416, mult=0.6, pressure=0.6, travelCm=491.02}, {impactSeconds=2.842, poseTime=2.607, mult=0.6, pressure=0.6, travelCm=559.22}} },
          { name = "下砸", kind = "special", mult = 0.7, pressure = 0.7, weight = 0, costShare = 0.5, duration = 4.33, impactSeconds = 1.718, pose = {asset="/HuaShira/Characters/Monster/FemaleThug/Anim/Double/FemaleThug_Double_Attack_06.FemaleThug_Double_Attack_06", start=1.438, impact=1.718, finish=1.978}, shieldImpact = "contact", travelCm = 97.92, hitWindows = {1.7182,1.9189} },
        },
      },
    },
    moves = {
      { name = "右打", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 3.83, impactSeconds = 0.967, pose = {asset="/HuaShira/Characters/Monster/FemaleThug/Anim/DaCaiDao/FemaleThug_DaCaiDao_Attack_02.FemaleThug_DaCaiDao_Attack_02", start=0.687, impact=0.967, finish=1.227}, shieldImpact = "contact", hitWindows = {0.9672,1.1399} },
      { name = "下砸", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 4.5, impactSeconds = 1.559, pose = {asset="/HuaShira/Characters/Monster/FemaleThug/Anim/DaCaiDao/FemaleThug_DaCaiDao_Attack_01.FemaleThug_DaCaiDao_Attack_01", start=1.279, impact=1.559, finish=1.819}, shieldImpact = "contact", hitWindows = {1.5590,1.6527} },
      { name = "左跑挥击", kind = "special", mult = 0.7, pressure = 0.7, weight = 100, costShare = 0.4, duration = 5.67, impactSeconds = 1.592, pose = {asset="/HuaShira/Characters/Monster/FemaleThug/Anim/DaCaiDao/FemaleThug_DaCaiDao_SpecialAttack_01.FemaleThug_DaCaiDao_SpecialAttack_01", start=1.312, impact=1.592, finish=1.852}, shieldImpact = "contact", hitWindows = {1.5922,1.9444,2.5036,2.6536} },
      { name = "左挥", kind = "normal", mult = 0.6, pressure = 0.6, weight = 100, costShare = 0, duration = 4.13, impactSeconds = 1.087, pose = {asset="/HuaShira/Characters/Monster/FemaleThug/Anim/DaCaiDao/FemaleThug_DaCaiDao_Attack_03.FemaleThug_DaCaiDao_Attack_03", start=0.807, impact=1.087, finish=1.347}, shieldImpact = "contact", hitWindows = {1.0870,1.2580} },
    },
  },
  ["027_XiaoXue"] = {
    name = "吞噬尸体的小雪",
    actors = { "BP_Monster_XiaoXue_C", "BP_Monster_XiaoXue_Base_C" },
    capsules = {
      ["BP_Monster_XiaoXue_C"] = {radius=52.5, height=120},
    },
    armorWear = {
      ["BP_Monster_XiaoXue_C"] = {contact=3},
    },
    bloodResistances = {
      ["BP_Monster_XiaoXue_C"] = {small=0.3, burst=0.3},
    },
    frostResistances = {
      ["BP_Monster_XiaoXue_C"] = {ice=-0.2, duration=-0.2},
    },
    poisonResistances = {
      ["BP_Monster_XiaoXue_C"] = {damage=1, buildup=1},
    },
    codexIcons = {
      ["BP_Monster_XiaoXue_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_XiaoXue_w.T_BP_Monster_XiaoXue_w",
    },
    hpBase = 9000,
    qiBase = 2400.0,
    variantQi = {
      ["BP_Monster_XiaoXue_Base_C"] = 0,
    },
    pressureBase = 100.0,
    variantPressure = {
      ["BP_Monster_XiaoXue_Base_C"] = 0,
    },
    attackBase = 100.0,
    variantAttack = {
      ["BP_Monster_XiaoXue_Base_C"] = 0,
    },
    inflictionBase = 1200.0,
    variantInfliction = {
      ["BP_Monster_XiaoXue_Base_C"] = 0,
    },
    displayAsset = "/HuaShira/Characters/EliteMonster/XiaoXue/SkinParts/XiaoXue_Body.XiaoXue_Body",
    idlePose = "/HuaShira/Characters/EliteMonster/XiaoXue/Anim/XiaoXue_Battle_Idle.XiaoXue_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/EliteMonster/XiaoXue/Weapon/XiaoXue_Weapon_DingPa.XiaoXue_Weapon_DingPa", parent="body", socket="weapon_r_Socket" },
      },
    },
    displayParts = {
      { name="CA_XiaoXue_Cloth02", asset="/HuaShira/Characters/EliteMonster/XiaoXue/SkinParts/CA_XiaoXue_Cloth02.CA_XiaoXue_Cloth02", parent="body", cloth=true },
      { name="CA_XiaoXue_Cloth01", asset="/HuaShira/Characters/EliteMonster/XiaoXue/SkinParts/CA_XiaoXue_Cloth01.CA_XiaoXue_Cloth01", parent="body", cloth=true },
    },
    moves = {
      { name = "s04 四连击", kind = "normal", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0, duration = 10.23, impactSeconds = 1.232, pose = {asset="/HuaShira/Characters/EliteMonster/XiaoXue/Anim/XiaoXue_SpecialAttack_04.XiaoXue_SpecialAttack_04", start=0.952, impact=1.232, finish=1.492}, shieldImpact = "contact", hitWindows = {1.2318,1.3318,4.0206,4.1206,5.0808,5.1808,6.1567,6.2567} },
      { name = "Middle 01 左横扫", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 4.13, impactSeconds = 1.093, pose = {asset="/HuaShira/Characters/EliteMonster/XiaoXue/Anim/XiaoXue_MiddleAttack_01.XiaoXue_MiddleAttack_01", start=0.813, impact=1.093, finish=1.353}, shieldImpact = "contact", hitWindows = {1.0934,1.2434} },
      { name = "Middle 02 右斜斩", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 4.33, impactSeconds = 1.387, pose = {asset="/HuaShira/Characters/EliteMonster/XiaoXue/Anim/XiaoXue_MiddleAttack_02.XiaoXue_MiddleAttack_02", start=1.107, impact=1.387, finish=1.647}, shieldImpact = "contact", hitWindows = {1.3868,1.5368} },
      { name = "s12 二连斩", kind = "special", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0.3, duration = 3.17, impactSeconds = 0.711, pose = {asset="/HuaShira/Characters/EliteMonster/XiaoXue/Anim/XiaoXue_SpecialAttack_12.XiaoXue_SpecialAttack_12", start=0.431, impact=0.711, finish=0.971}, shieldImpact = "contact", hitWindows = {0.7107,0.8607,1.3023,1.4523} },
    },
  },
  ["028_YanYan"] = {
    name = "疯婆子奎艳艳",
    actors = { "BP_Monster_YanYan_Base_C", "BP_Monster_YanYan_Club_C" },
    capsules = {
      ["BP_Monster_YanYan_Base_C"] = {radius=62.5, height=120},
      ["BP_Monster_YanYan_Club_C"] = {radius=62.5, height=120},
    },
    armorWear = {
      ["BP_Monster_YanYan_Base_C"] = {contact=3},
      ["BP_Monster_YanYan_Club_C"] = {contact=3},
    },
    frostResistances = {
      ["BP_Monster_YanYan_Base_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_YanYan_Club_C"] = {ice=-0.16, duration=-0.16},
    },
    poisonResistances = {
      ["BP_Monster_YanYan_Base_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_YanYan_Club_C"] = {damage=-0.16, buildup=-0.16},
    },
    codexIcons = {
      ["BP_Monster_YanYan_Club_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_YanYan_Club_w.T_BP_Monster_YanYan_Club_w",
    },
    hpBase = 8000,
    qiBase = 2400.0,
    pressureBase = 140.0,
    attackBase = 140.0,
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/EliteMonster/YanYan/SkinParts/YanYan_Body.YanYan_Body",
    idlePose = "/HuaShira/Characters/EliteMonster/YanYan/Anim/YanYan_Battle_Idle.YanYan_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/EliteMonster/YanYan/Weapon/YanYan_Weapon_LangYa.YanYan_Weapon_LangYa", parent="body", socket="weapon_r_Socket" },
      },
    },
    displayParts = {
      { name="CA_YanYan_Cloth01", asset="/HuaShira/Characters/EliteMonster/YanYan/SkinParts/CA_YanYan_Cloth01.CA_YanYan_Cloth01", parent="body", cloth=true },
      { name="CA_YanYan_Cloth02", asset="/HuaShira/Characters/EliteMonster/YanYan/SkinParts/CA_YanYan_Cloth02.CA_YanYan_Cloth02", parent="body", cloth=true },
      { name="CA_YanYan_Cloth03", asset="/HuaShira/Characters/EliteMonster/YanYan/SkinParts/CA_YanYan_Cloth03.CA_YanYan_Cloth03", parent="body", cloth=true },
    },
    moves = {
      { name = "上撩攻击", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 5.0, impactSeconds = 1.849, pose = {asset="/HuaShira/Characters/EliteMonster/YanYan/Anim/YanYan_HeavyAttack_02.YanYan_HeavyAttack_02", start=1.569, impact=1.849, finish=2.109}, shieldImpact = "contact", hitWindows = {1.8491,2.0238} },
      { name = "黑光跳跃砸", kind = "special", mult = 2.0, pressure = 2, weight = 100, costShare = 0.5, duration = 5.47, impactSeconds = 1.794, pose = {asset="/HuaShira/Characters/EliteMonster/YanYan/Anim/HuangPi/YanYan_SpecialAttack_15.YanYan_SpecialAttack_15", start=1.814, impact=2.094, finish=2.354}, shieldImpact = "contact", hitWindows = {1.7942,1.9462} },
      { name = "技能-慢刀三连", kind = "special", mult = 1.5, pressure = 1.5, weight = 100, costShare = 0.4, duration = 9.67, impactSeconds = 1.642, pose = {asset="/HuaShira/Characters/EliteMonster/YanYan/Anim/HuangPi/YanYan_SpecialAttack_12.YanYan_SpecialAttack_12", start=1.362, impact=1.642, finish=1.902}, shieldImpact = "contact", hitWindows = {1.6416,1.7916,2.6687,2.8773,4.4811,4.6631} },
      { name = "黑光原地砸", kind = "special", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0.5, duration = 2.33, impactSeconds = 1.359, pose = {asset="/HuaShira/Characters/EliteMonster/YanYan/Anim/YanYan_SpecialAttack_9_B.YanYan_SpecialAttack_9_B", start=1.079, impact=1.359, finish=1.619}, shieldImpact = "contact", hitWindows = {1.3593,1.5093} },
    },
  },
  ["034_EMei"] = {
    name = "白山女探 / 白山女徒 / 白山双刺护法 / 白山剑护法 / 红衣女剑客",
    actors = { "BP_Monster_EMei_Base_C", "BP_Monster_EMei_Crossbow_C", "BP_Monster_EMei_Crossbow_NPChelper_C", "BP_Monster_EMei_Crossbow_NPChelper_XiGu_01_C", "BP_Monster_EMei_Crossbow_NPChelper_XiGu_02_C", "BP_Monster_EMei_EMeiCi_C", "BP_Monster_EMei_NPCHelper_XiaoJu_C", "BP_Monster_EMei_ShuangCi_C", "BP_Monster_EMei_Sword_DouLi_C", "BP_Monster_EMei_Sword_DouLi_BuMieXiaDan_HJ_C", "BP_Monster_EMei_Sword_DouLi_BuMieXiaDan_ZDDY_C", "BP_Monster_EMei_Sword_DouLi_Summon_C", "BP_Monster_EMei_Sword_Ice_C", "BP_Monster_EMei_Sword_JianZhen_C", "BP_Monster_EMei_Sword_NotUsed_C", "BP_Monster_EMei_Sword_NPC_C", "BP_Monster_EMei_Sword_Top_C" },
    capsules = {
      ["BP_Monster_EMei_Sword_DouLi_BuMieXiaDan_HJ_C"] = {radius=50.4, height=115.2},
      ["BP_Monster_EMei_Sword_DouLi_BuMieXiaDan_ZDDY_C"] = {radius=50.4, height=115.2},
      ["BP_Monster_EMei_Sword_DouLi_C"] = {radius=50.4, height=115.2},
      ["BP_Monster_EMei_Sword_DouLi_Summon_C"] = {radius=50.4, height=115.2},
      ["BP_Monster_EMei_Sword_JianZhen_C"] = {radius=60, height=96},
      ["BP_Monster_EMei_Sword_NPC_C"] = {radius=60, height=96},
      ["BP_Monster_EMei_Sword_Top_C"] = {radius=60, height=96},
    },
    armorWear = {
      ["BP_Monster_EMei_Crossbow_C"] = {contact=0.2},
      ["BP_Monster_EMei_Crossbow_NPChelper_C"] = {contact=0.2},
      ["BP_Monster_EMei_Crossbow_NPChelper_XiGu_01_C"] = {contact=0.2},
      ["BP_Monster_EMei_Crossbow_NPChelper_XiGu_02_C"] = {contact=0.2},
      ["BP_Monster_EMei_EMeiCi_C"] = {contact=0.2},
      ["BP_Monster_EMei_NPCHelper_XiaoJu_C"] = {contact=0.2},
      ["BP_Monster_EMei_ShuangCi_C"] = {contact=0.2},
      ["BP_Monster_EMei_Sword_DouLi_BuMieXiaDan_HJ_C"] = {contact=0.3},
      ["BP_Monster_EMei_Sword_DouLi_BuMieXiaDan_ZDDY_C"] = {contact=0.3},
      ["BP_Monster_EMei_Sword_DouLi_C"] = {contact=0.3},
      ["BP_Monster_EMei_Sword_DouLi_Summon_C"] = {contact=0.3},
      ["BP_Monster_EMei_Sword_Ice_C"] = {contact=0.3},
      ["BP_Monster_EMei_Sword_JianZhen_C"] = {contact=0.3},
      ["BP_Monster_EMei_Sword_NPC_C"] = {contact=0.3},
      ["BP_Monster_EMei_Sword_NotUsed_C"] = {contact=0.3},
      ["BP_Monster_EMei_Sword_Top_C"] = {contact=0.3},
    },
    lightningResistances = {
      ["BP_Monster_EMei_Crossbow_C"] = {damage=0.3},
      ["BP_Monster_EMei_Crossbow_NPChelper_C"] = {damage=0.3},
      ["BP_Monster_EMei_Crossbow_NPChelper_XiGu_01_C"] = {damage=0.3},
      ["BP_Monster_EMei_Crossbow_NPChelper_XiGu_02_C"] = {damage=0.3},
      ["BP_Monster_EMei_EMeiCi_C"] = {damage=0.3},
      ["BP_Monster_EMei_NPCHelper_XiaoJu_C"] = {damage=0.3},
      ["BP_Monster_EMei_ShuangCi_C"] = {damage=0.3},
      ["BP_Monster_EMei_Sword_DouLi_BuMieXiaDan_HJ_C"] = {damage=0.3},
      ["BP_Monster_EMei_Sword_DouLi_BuMieXiaDan_ZDDY_C"] = {damage=0.3},
      ["BP_Monster_EMei_Sword_DouLi_C"] = {damage=0.3},
      ["BP_Monster_EMei_Sword_DouLi_Summon_C"] = {damage=0.3},
      ["BP_Monster_EMei_Sword_Ice_C"] = {damage=0.3},
      ["BP_Monster_EMei_Sword_JianZhen_C"] = {damage=0.3},
      ["BP_Monster_EMei_Sword_NPC_C"] = {damage=0.3},
      ["BP_Monster_EMei_Sword_NotUsed_C"] = {damage=0.3},
      ["BP_Monster_EMei_Sword_Top_C"] = {damage=0.3},
    },
    poisonResistances = {
      ["BP_Monster_EMei_Crossbow_NPChelper_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_EMei_Crossbow_NPChelper_XiGu_01_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_EMei_Crossbow_NPChelper_XiGu_02_C"] = {damage=-0.16, buildup=-0.16},
    },
    codexNames = {
      ["BP_Monster_EMei_Crossbow_C"] = "白山女探",
      ["BP_Monster_EMei_EMeiCi_C"] = "白山女徒",
      ["BP_Monster_EMei_ShuangCi_C"] = "白山双刺护法",
      ["BP_Monster_EMei_Sword_DouLi_C"] = "白山剑护法",
      ["BP_Monster_EMei_Sword_Top_C"] = "红衣女剑客",
    },
    codexIcons = {
      ["BP_Monster_EMei_Crossbow_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_EMei_Crossbow_w.T_BP_Monster_EMei_Crossbow_w",
      ["BP_Monster_EMei_EMeiCi_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_EMei_EMeiCi_w.T_BP_Monster_EMei_EMeiCi_w",
      ["BP_Monster_EMei_ShuangCi_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_EMei_ShuangCi_w.T_BP_Monster_EMei_ShuangCi_w",
      ["BP_Monster_EMei_Sword_DouLi_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_EMei_Sword_DouLi_w.T_BP_Monster_EMei_Sword_DouLi_w",
      ["BP_Monster_EMei_Sword_Top_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_EMei_Sword_Top_w.T_BP_Monster_EMei_Sword_Top_w",
    },
    remnantClasses = {
      ["/PBZCombatAsset/ActorData/Mobs/034_EMei/BP_Monster_EMei_Crossbow.BP_Monster_EMei_Crossbow_C"] = "白山女探",
      ["/PBZCombatAsset/ActorData/Mobs/034_EMei/BP_Monster_EMei_EMeiCi.BP_Monster_EMei_EMeiCi_C"] = "白山女徒",
      ["/PBZCombatAsset/ActorData/Mobs/034_EMei/BP_Monster_EMei_ShuangCi.BP_Monster_EMei_ShuangCi_C"] = "白山双刺护法",
      ["/PBZCombatAsset/ActorData/Mobs/034_EMei/BP_Monster_EMei_Sword_DouLi.BP_Monster_EMei_Sword_DouLi_C"] = "白山剑护法",
    },
    trainerRegions = {
      ["BP_Monster_EMei_Crossbow_C"] = "PangZhen",
      ["BP_Monster_EMei_EMeiCi_C"] = "FuJiZhiLin",
      ["BP_Monster_EMei_ShuangCi_C"] = "PangZhen",
      ["BP_Monster_EMei_Sword_DouLi_C"] = "HouJie",
    },
    hpBase = 660,
    variantHp = {
      ["BP_Monster_EMei_EMeiCi_C"] = 935.0,
      ["BP_Monster_EMei_NPCHelper_XiaoJu_C"] = 935.0,
      ["BP_Monster_EMei_ShuangCi_C"] = 1445.0,
      ["BP_Monster_EMei_Sword_DouLi_BuMieXiaDan_HJ_C"] = 1700.0,
      ["BP_Monster_EMei_Sword_DouLi_BuMieXiaDan_ZDDY_C"] = 1700.0,
      ["BP_Monster_EMei_Sword_DouLi_C"] = 1700.0,
      ["BP_Monster_EMei_Sword_DouLi_Summon_C"] = 1700.0,
      ["BP_Monster_EMei_Sword_Ice_C"] = 1445.0,
      ["BP_Monster_EMei_Sword_JianZhen_C"] = 5800.0,
      ["BP_Monster_EMei_Sword_NPC_C"] = 5800.0,
      ["BP_Monster_EMei_Sword_NotUsed_C"] = 1445.0,
      ["BP_Monster_EMei_Sword_Top_C"] = 5800.0,
    },
    qiBase = 400.0,
    variantQi = {
      ["BP_Monster_EMei_Base_C"] = 0,
      ["BP_Monster_EMei_ShuangCi_C"] = 550.0,
      ["BP_Monster_EMei_Sword_DouLi_BuMieXiaDan_HJ_C"] = 1100.0,
      ["BP_Monster_EMei_Sword_DouLi_BuMieXiaDan_ZDDY_C"] = 1100.0,
      ["BP_Monster_EMei_Sword_DouLi_C"] = 1100.0,
      ["BP_Monster_EMei_Sword_DouLi_Summon_C"] = 1100.0,
      ["BP_Monster_EMei_Sword_Ice_C"] = 935.0,
      ["BP_Monster_EMei_Sword_JianZhen_C"] = 1700.0,
      ["BP_Monster_EMei_Sword_NPC_C"] = 1700.0,
      ["BP_Monster_EMei_Sword_NotUsed_C"] = 935.0,
      ["BP_Monster_EMei_Sword_Top_C"] = 1700.0,
    },
    pressureBase = 100.0,
    variantPressure = {
      ["BP_Monster_EMei_Base_C"] = 0,
      ["BP_Monster_EMei_Sword_DouLi_Summon_C"] = 20.0,
    },
    attackBase = 100.0,
    variantAttack = {
      ["BP_Monster_EMei_Base_C"] = 0,
      ["BP_Monster_EMei_Crossbow_NPChelper_C"] = 400.0,
      ["BP_Monster_EMei_Crossbow_NPChelper_XiGu_01_C"] = 400.0,
      ["BP_Monster_EMei_Crossbow_NPChelper_XiGu_02_C"] = 400.0,
      ["BP_Monster_EMei_Sword_DouLi_Summon_C"] = 20.0,
    },
    inflictionBase = 1000.0,
    variantInfliction = {
      ["BP_Monster_EMei_Base_C"] = 0,
      ["BP_Monster_EMei_Sword_JianZhen_C"] = 1200.0,
      ["BP_Monster_EMei_Sword_NPC_C"] = 1200.0,
      ["BP_Monster_EMei_Sword_Top_C"] = 1200.0,
    },
    displayAsset = "/HuaShira/Characters/Monster/EMei/BaiShan_HuFa.BaiShan_HuFa",
    idlePose = "/HuaShira/Characters/Monster/EMei/Anim/Locomotion/EMei_Battle_Idle_01.EMei_Battle_Idle_01",
    weaponSets = {
      {
      },
      {
        { name="weapon_r_Socket", asset="/HuaShira/Weapon/Monster/EMei/EMei_Weapon.EMei_Weapon", parent="body", socket="weapon_r_Socket" },
        { name="weapon_l_Socket", asset="/HuaShira/Weapon/Monster/EMei/EMei_Weapon.EMei_Weapon", parent="body", socket="weapon_l_Socket" },
      },
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/Monster/EMei/Weapon/BaiShan_ShuangCi_Weapon.BaiShan_ShuangCi_Weapon", parent="body", socket="weapon_r_Socket" },
        { name="weapon_l_Socket", asset="/HuaShira/Characters/Monster/EMei/Weapon/BaiShan_ShuangCi_Weapon.BaiShan_ShuangCi_Weapon", parent="body", socket="weapon_l_Socket" },
      },
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/Monster/EMei/Weapon/BaiShan_NvJian_Sword.BaiShan_NvJian_Sword", parent="body", socket="weapon_r_Socket" },
      },
    },
    weaponSet = 1,
    variantWeaponSet = {
      ["BP_Monster_EMei_EMeiCi_C"] = 2,
      ["BP_Monster_EMei_NPCHelper_XiaoJu_C"] = 2,
      ["BP_Monster_EMei_ShuangCi_C"] = 3,
      ["BP_Monster_EMei_Sword_DouLi_BuMieXiaDan_HJ_C"] = 4,
      ["BP_Monster_EMei_Sword_DouLi_BuMieXiaDan_ZDDY_C"] = 4,
      ["BP_Monster_EMei_Sword_DouLi_C"] = 4,
      ["BP_Monster_EMei_Sword_DouLi_Summon_C"] = 4,
      ["BP_Monster_EMei_Sword_Ice_C"] = 4,
      ["BP_Monster_EMei_Sword_JianZhen_C"] = 4,
      ["BP_Monster_EMei_Sword_NPC_C"] = 4,
      ["BP_Monster_EMei_Sword_NotUsed_C"] = 4,
      ["BP_Monster_EMei_Sword_Top_C"] = 4,
    },
    variants = {
      ["BP_Monster_EMei_EMeiCi_C"] = {
        displayAsset = "/HuaShira/Characters/Monster/EMei/SkinParts/EMei/EMei_Body.EMei_Body",
        displayParts = {
          { name="SkeletalMesh", asset="/HuaShira/Characters/Monster/EMei/SkinParts/EMei/EMei_Cloth_00.EMei_Cloth_00", parent="body" },
          { name="meshhead", asset="/HuaShira/Characters/Monster/EMei/SkinParts/EMei/EMei_Head.EMei_Head", parent="body" },
        },
        idlePose = "/HuaShira/Characters/Monster/EMei/Anim/Locomotion/EMei_Battle_Idle_01.EMei_Battle_Idle_01",
        moves = {
          { name = "快速戳1", kind = "normal", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0, duration = 1.47, impactSeconds = 0.272, pose = {asset="/HuaShira/Characters/Monster/EMei/Anim/EMei_HeavyAttack_01.EMei_HeavyAttack_01", start=0.000, impact=0.272, finish=0.532}, shieldImpact = "contact", travelCm = 14.55 },
          { name = "二连前冲变奏戳1", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.2, duration = 1.67, impactSeconds = 0.374, pose = {asset="/HuaShira/Characters/Monster/EMei/Anim/EMei_SpecialAttack_01_BanBen2.EMei_SpecialAttack_01_BanBen2", start=0.194, impact=0.474, finish=0.734}, shieldImpact = "contact", travelCm = 14.97 },
          { name = "踢腿后跳2", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.2, duration = 3.53, impactSeconds = 0.493, pose = {asset="/HuaShira/Characters/Monster/EMei/Anim/EMei_SpecialAttack_02_BanBen2.EMei_SpecialAttack_02_BanBen2", start=0.213, impact=0.493, finish=0.753}, shieldImpact = "contact", travelCm = 8.55 },
          { name = "右闪突进攻击", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.3, duration = 8.67, impactSeconds = 4.29, pose = {asset="/HuaShira/Characters/Monster/EMei/Anim/EMei_SpecialAttack_05.EMei_SpecialAttack_05", start=4.010, impact=4.290, finish=4.550}, shieldImpact = "contact", travelCm = 1788 },
        },
      },
    },
    moves = {
      { name = "快速戳1", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 1.47, impactSeconds = 0.272, pose = {asset="/HuaShira/Characters/Monster/EMei/Anim/EMei_HeavyAttack_01.EMei_HeavyAttack_01", start=0.000, impact=0.272, finish=0.532}, shieldImpact = "contact", travelCm = 14.55, hitWindows = {0.2718,0.3718} },
      { name = "二连前冲变奏戳1", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.2, duration = 1.77, impactSeconds = 0.474, pose = {asset="/HuaShira/Characters/Monster/EMei/Anim/EMei_SpecialAttack_01_BanBen2.EMei_SpecialAttack_01_BanBen2", start=0.194, impact=0.474, finish=0.734}, shieldImpact = "contact", travelCm = 14.97, hitWindows = {0.4742,0.5742,0.7551,0.9551} },
      { name = "右闪攻击1", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.2, duration = 2.7, impactSeconds = 0.925, pose = {asset="/HuaShira/Characters/Monster/EMei/Anim/EMei_SpecialAttack_06.EMei_SpecialAttack_06", start=0.645, impact=0.925, finish=1.185}, shieldImpact = "contact", hitWindows = {0.9250,1.0250,1.1142,1.2142} },
      { name = "二连前冲变奏戳2", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.2, duration = 2.83, impactSeconds = 0.706, pose = {asset="/HuaShira/Characters/Monster/EMei/Anim/EMei_SpecialAttack_01_BanBen1.EMei_SpecialAttack_01_BanBen1", start=0.426, impact=0.706, finish=0.966}, shieldImpact = "contact", hitWindows = {0.7061,0.8061,1.1754,1.2754} },
    },
  },
  ["035_HuaShan"] = {
    name = "七星剑阵：大师兄 / 大师兄的绝望剑意 / 无面剑客队长 / 血剑客 / 无面剑客 / 悲痛欲绝的阿瑾 / 紫衣双剑客",
    actors = { "BP_Monster_HuaShan_Base_C", "BP_Monster_HuaShan_Blue_C", "BP_Monster_HuaShan_Blue_NPC_C", "BP_Monster_HuaShan_CaoOu_C", "BP_Monster_HuaShan_JianOu_C", "BP_Monster_HuaShan_Normal_Blue_C", "BP_Monster_HuaShan_Normal_Blue_Summon_C", "BP_Monster_HuaShan_Normal_Red_C", "BP_Monster_HuaShan_Normal_White_C", "BP_Monster_HuaShan_Normal_White_NPCHelper_ZDDY_001_C", "BP_Monster_HuaShan_Normal_White_Summon_C", "BP_Monster_HuaShan_NpcHelper_White_XiGu_01_C", "BP_Monster_HuaShan_NpcHelper_White_XiGu_02_C", "BP_Monster_HuaShan_NpcHelper_White_XiGu_03_C", "BP_Monster_HuaShan_RedTroop_BigBro_C", "BP_Monster_HuaShan_RedTroop_Soldier_C", "BP_Monster_HuaShan_TwinSword_C", "BP_Monster_HuaShan_TwinSword_BuMieXiaDan_HJ_C", "BP_Monster_HuaShan_TwinSword_BuMieXiaDan_ZDDY_C", "BP_Monster_HuaShan_TwinSword_NpcHelper_PangZhen_C", "BP_Monster_HuaShan_TwinSword_Summon_C", "BP_Monster_HuaShan_White_C" },
    capsules = {
      ["BP_Monster_HuaShan_Base_C"] = {radius=55, height=98},
      ["BP_Monster_HuaShan_Blue_C"] = {radius=60.5, height=107.8},
      ["BP_Monster_HuaShan_Blue_NPC_C"] = {radius=60.5, height=107.8},
      ["BP_Monster_HuaShan_CaoOu_C"] = {radius=55, height=98},
      ["BP_Monster_HuaShan_JianOu_C"] = {radius=77, height=165},
      ["BP_Monster_HuaShan_Normal_Blue_C"] = {radius=55, height=98},
      ["BP_Monster_HuaShan_Normal_Blue_Summon_C"] = {radius=55, height=98},
      ["BP_Monster_HuaShan_Normal_Red_C"] = {radius=60.5, height=107.8},
      ["BP_Monster_HuaShan_Normal_White_C"] = {radius=55, height=98},
      ["BP_Monster_HuaShan_Normal_White_NPCHelper_ZDDY_001_C"] = {radius=55, height=98},
      ["BP_Monster_HuaShan_Normal_White_Summon_C"] = {radius=55, height=98},
      ["BP_Monster_HuaShan_NpcHelper_White_XiGu_01_C"] = {radius=55, height=98},
      ["BP_Monster_HuaShan_NpcHelper_White_XiGu_02_C"] = {radius=55, height=98},
      ["BP_Monster_HuaShan_NpcHelper_White_XiGu_03_C"] = {radius=55, height=98},
      ["BP_Monster_HuaShan_RedTroop_BigBro_C"] = {radius=60.5, height=107.8},
      ["BP_Monster_HuaShan_RedTroop_Soldier_C"] = {radius=55, height=98},
      ["BP_Monster_HuaShan_TwinSword_BuMieXiaDan_HJ_C"] = {radius=66, height=117.6},
      ["BP_Monster_HuaShan_TwinSword_BuMieXiaDan_ZDDY_C"] = {radius=66, height=117.6},
      ["BP_Monster_HuaShan_TwinSword_C"] = {radius=66, height=117.6},
      ["BP_Monster_HuaShan_TwinSword_NpcHelper_PangZhen_C"] = {radius=55, height=98},
      ["BP_Monster_HuaShan_TwinSword_Summon_C"] = {radius=66, height=117.6},
      ["BP_Monster_HuaShan_White_C"] = {radius=55, height=98},
    },
    armorWear = {
      ["BP_Monster_HuaShan_Blue_C"] = {contact=0.3},
      ["BP_Monster_HuaShan_Blue_NPC_C"] = {contact=0.3},
      ["BP_Monster_HuaShan_CaoOu_C"] = {contact=0.3},
      ["BP_Monster_HuaShan_JianOu_C"] = {contact=0.3},
      ["BP_Monster_HuaShan_Normal_Blue_C"] = {contact=0.3},
      ["BP_Monster_HuaShan_Normal_Blue_Summon_C"] = {contact=0.3},
      ["BP_Monster_HuaShan_Normal_Red_C"] = {contact=0.3},
      ["BP_Monster_HuaShan_Normal_White_C"] = {contact=0.3},
      ["BP_Monster_HuaShan_Normal_White_NPCHelper_ZDDY_001_C"] = {contact=0.3},
      ["BP_Monster_HuaShan_Normal_White_Summon_C"] = {contact=0.3},
      ["BP_Monster_HuaShan_NpcHelper_White_XiGu_01_C"] = {contact=0.3},
      ["BP_Monster_HuaShan_NpcHelper_White_XiGu_02_C"] = {contact=0.3},
      ["BP_Monster_HuaShan_NpcHelper_White_XiGu_03_C"] = {contact=0.3},
      ["BP_Monster_HuaShan_RedTroop_BigBro_C"] = {contact=0.3},
      ["BP_Monster_HuaShan_RedTroop_Soldier_C"] = {contact=0.3},
      ["BP_Monster_HuaShan_TwinSword_BuMieXiaDan_HJ_C"] = {contact=0.3},
      ["BP_Monster_HuaShan_TwinSword_BuMieXiaDan_ZDDY_C"] = {contact=0.3},
      ["BP_Monster_HuaShan_TwinSword_C"] = {contact=0.3},
      ["BP_Monster_HuaShan_TwinSword_NpcHelper_PangZhen_C"] = {contact=0.3},
      ["BP_Monster_HuaShan_TwinSword_Summon_C"] = {contact=0.3},
      ["BP_Monster_HuaShan_White_C"] = {contact=0.3},
    },
    bloodResistances = {
      ["BP_Monster_HuaShan_CaoOu_C"] = {small=1, burst=1},
      ["BP_Monster_HuaShan_JianOu_C"] = {small=0.3, burst=0.6},
    },
    frostResistances = {
      ["BP_Monster_HuaShan_CaoOu_C"] = {ice=1, duration=1},
      ["BP_Monster_HuaShan_JianOu_C"] = {ice=0.3, duration=0.3},
    },
    lightningResistances = {
      ["BP_Monster_HuaShan_Blue_C"] = {damage=0.3},
      ["BP_Monster_HuaShan_Blue_NPC_C"] = {damage=0.3},
      ["BP_Monster_HuaShan_CaoOu_C"] = {damage=1},
      ["BP_Monster_HuaShan_JianOu_C"] = {damage=0.6},
      ["BP_Monster_HuaShan_Normal_Blue_C"] = {damage=0.3},
      ["BP_Monster_HuaShan_Normal_Blue_Summon_C"] = {damage=0.3},
      ["BP_Monster_HuaShan_Normal_Red_C"] = {damage=0.3},
      ["BP_Monster_HuaShan_Normal_White_C"] = {damage=0.3},
      ["BP_Monster_HuaShan_Normal_White_NPCHelper_ZDDY_001_C"] = {damage=0.3},
      ["BP_Monster_HuaShan_Normal_White_Summon_C"] = {damage=0.3},
      ["BP_Monster_HuaShan_NpcHelper_White_XiGu_01_C"] = {damage=0.3},
      ["BP_Monster_HuaShan_NpcHelper_White_XiGu_02_C"] = {damage=0.3},
      ["BP_Monster_HuaShan_NpcHelper_White_XiGu_03_C"] = {damage=0.3},
      ["BP_Monster_HuaShan_RedTroop_BigBro_C"] = {damage=0.3},
      ["BP_Monster_HuaShan_RedTroop_Soldier_C"] = {damage=0.3},
      ["BP_Monster_HuaShan_TwinSword_BuMieXiaDan_HJ_C"] = {damage=0.3},
      ["BP_Monster_HuaShan_TwinSword_BuMieXiaDan_ZDDY_C"] = {damage=0.3},
      ["BP_Monster_HuaShan_TwinSword_C"] = {damage=0.3},
      ["BP_Monster_HuaShan_TwinSword_NpcHelper_PangZhen_C"] = {damage=0.3},
      ["BP_Monster_HuaShan_TwinSword_Summon_C"] = {damage=0.3},
      ["BP_Monster_HuaShan_White_C"] = {damage=0.3},
    },
    poisonResistances = {
      ["BP_Monster_HuaShan_CaoOu_C"] = {damage=1, buildup=1},
      ["BP_Monster_HuaShan_JianOu_C"] = {damage=1, buildup=1},
    },
    codexNames = {
      ["BP_Monster_HuaShan_Blue_C"] = "七星剑阵：大师兄",
      ["BP_Monster_HuaShan_JianOu_C"] = "大师兄的绝望剑意",
      ["BP_Monster_HuaShan_Normal_Blue_C"] = "无面剑客队长",
      ["BP_Monster_HuaShan_Normal_Red_C"] = "血剑客",
      ["BP_Monster_HuaShan_Normal_White_C"] = "无面剑客",
      ["BP_Monster_HuaShan_RedTroop_BigBro_C"] = "悲痛欲绝的阿瑾",
      ["BP_Monster_HuaShan_TwinSword_C"] = "紫衣双剑客",
    },
    codexIcons = {
      ["BP_Monster_HuaShan_Blue_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_HuaShan_Blue_w.T_BP_Monster_HuaShan_Blue_w",
      ["BP_Monster_HuaShan_JianOu_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_HuaShan_JianOu_w.T_BP_Monster_HuaShan_JianOu_w",
      ["BP_Monster_HuaShan_Normal_Blue_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_HuaShan_Normal_Blue_w.T_BP_Monster_HuaShan_Normal_Blue_w",
      ["BP_Monster_HuaShan_Normal_Red_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_HuaShan_Normal_Red_w.T_BP_Monster_HuaShan_Normal_Red_w",
      ["BP_Monster_HuaShan_Normal_White_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_HuaShan_Normal_White_w.T_BP_Monster_HuaShan_Normal_White_w",
      ["BP_Monster_HuaShan_RedTroop_BigBro_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_HuaShan_RedTroop_BigBro_w.T_BP_Monster_HuaShan_RedTroop_BigBro_w",
      ["BP_Monster_HuaShan_TwinSword_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_HuaShan_TwinSword_w.T_BP_Monster_HuaShan_TwinSword_w",
    },
    remnantClasses = {
      ["/PBZCombatAsset/ActorData/Mobs/035_HuaShan/BP_Monster_HuaShan_Normal_Blue.BP_Monster_HuaShan_Normal_Blue_C"] = "无面剑客队长",
      ["/PBZCombatAsset/ActorData/Mobs/035_HuaShan/BP_Monster_HuaShan_Normal_Red.BP_Monster_HuaShan_Normal_Red_C"] = "血剑客",
      ["/PBZCombatAsset/ActorData/Mobs/035_HuaShan/BP_Monster_HuaShan_Normal_White.BP_Monster_HuaShan_Normal_White_C"] = "无面剑客",
      ["/PBZCombatAsset/ActorData/Mobs/035_HuaShan/BP_Monster_HuaShan_TwinSword.BP_Monster_HuaShan_TwinSword_C"] = "紫衣双剑客",
    },
    trainerRegions = {
      ["BP_Monster_HuaShan_Normal_Blue_C"] = "PangZhen",
      ["BP_Monster_HuaShan_Normal_Red_C"] = "HouJie",
      ["BP_Monster_HuaShan_Normal_White_C"] = "XiGu",
      ["BP_Monster_HuaShan_TwinSword_C"] = "HouJie",
    },
    hpBase = 6500,
    variantHp = {
      ["BP_Monster_HuaShan_CaoOu_C"] = 1500.0,
      ["BP_Monster_HuaShan_JianOu_C"] = 9000.0,
      ["BP_Monster_HuaShan_Normal_Blue_C"] = 1700.0,
      ["BP_Monster_HuaShan_Normal_Blue_Summon_C"] = 1700.0,
      ["BP_Monster_HuaShan_Normal_Red_C"] = 1700.0,
      ["BP_Monster_HuaShan_Normal_White_C"] = 1100.0,
      ["BP_Monster_HuaShan_Normal_White_NPCHelper_ZDDY_001_C"] = 1100.0,
      ["BP_Monster_HuaShan_Normal_White_Summon_C"] = 1100.0,
      ["BP_Monster_HuaShan_NpcHelper_White_XiGu_01_C"] = 1100.0,
      ["BP_Monster_HuaShan_NpcHelper_White_XiGu_02_C"] = 1100.0,
      ["BP_Monster_HuaShan_NpcHelper_White_XiGu_03_C"] = 1100.0,
      ["BP_Monster_HuaShan_RedTroop_Soldier_C"] = 1100.0,
      ["BP_Monster_HuaShan_TwinSword_BuMieXiaDan_HJ_C"] = 2000.0,
      ["BP_Monster_HuaShan_TwinSword_BuMieXiaDan_ZDDY_C"] = 2000.0,
      ["BP_Monster_HuaShan_TwinSword_C"] = 2000.0,
      ["BP_Monster_HuaShan_TwinSword_NpcHelper_PangZhen_C"] = 2000.0,
      ["BP_Monster_HuaShan_TwinSword_Summon_C"] = 2000.0,
      ["BP_Monster_HuaShan_White_C"] = 1100.0,
    },
    qiBase = 1700.0,
    variantQi = {
      ["BP_Monster_HuaShan_Base_C"] = 0,
      ["BP_Monster_HuaShan_CaoOu_C"] = 70.0,
      ["BP_Monster_HuaShan_JianOu_C"] = 2400.0,
      ["BP_Monster_HuaShan_Normal_Blue_C"] = 1100.0,
      ["BP_Monster_HuaShan_Normal_Blue_Summon_C"] = 1100.0,
      ["BP_Monster_HuaShan_Normal_Red_C"] = 1100.0,
      ["BP_Monster_HuaShan_Normal_White_C"] = 800.0,
      ["BP_Monster_HuaShan_Normal_White_NPCHelper_ZDDY_001_C"] = 800.0,
      ["BP_Monster_HuaShan_Normal_White_Summon_C"] = 800.0,
      ["BP_Monster_HuaShan_NpcHelper_White_XiGu_01_C"] = 800.0,
      ["BP_Monster_HuaShan_NpcHelper_White_XiGu_02_C"] = 800.0,
      ["BP_Monster_HuaShan_NpcHelper_White_XiGu_03_C"] = 800.0,
      ["BP_Monster_HuaShan_RedTroop_Soldier_C"] = 800.0,
      ["BP_Monster_HuaShan_TwinSword_BuMieXiaDan_HJ_C"] = 1100.0,
      ["BP_Monster_HuaShan_TwinSword_BuMieXiaDan_ZDDY_C"] = 1100.0,
      ["BP_Monster_HuaShan_TwinSword_C"] = 1100.0,
      ["BP_Monster_HuaShan_TwinSword_NpcHelper_PangZhen_C"] = 1100.0,
      ["BP_Monster_HuaShan_TwinSword_Summon_C"] = 1100.0,
      ["BP_Monster_HuaShan_White_C"] = 800.0,
    },
    pressureBase = 100.0,
    variantPressure = {
      ["BP_Monster_HuaShan_Base_C"] = 0,
      ["BP_Monster_HuaShan_Normal_Blue_Summon_C"] = 20.0,
      ["BP_Monster_HuaShan_Normal_White_Summon_C"] = 20.0,
      ["BP_Monster_HuaShan_TwinSword_Summon_C"] = 20.0,
    },
    attackBase = 100.0,
    variantAttack = {
      ["BP_Monster_HuaShan_Base_C"] = 0,
      ["BP_Monster_HuaShan_Normal_Blue_Summon_C"] = 20.0,
      ["BP_Monster_HuaShan_Normal_White_Summon_C"] = 20.0,
      ["BP_Monster_HuaShan_TwinSword_Summon_C"] = 20.0,
    },
    inflictionBase = 1200.0,
    variantInfliction = {
      ["BP_Monster_HuaShan_Base_C"] = 0,
      ["BP_Monster_HuaShan_CaoOu_C"] = 1000.0,
      ["BP_Monster_HuaShan_Normal_Blue_C"] = 1000.0,
      ["BP_Monster_HuaShan_Normal_Blue_Summon_C"] = 1000.0,
      ["BP_Monster_HuaShan_Normal_Red_C"] = 1000.0,
      ["BP_Monster_HuaShan_Normal_White_C"] = 1000.0,
      ["BP_Monster_HuaShan_Normal_White_NPCHelper_ZDDY_001_C"] = 1000.0,
      ["BP_Monster_HuaShan_Normal_White_Summon_C"] = 1000.0,
      ["BP_Monster_HuaShan_NpcHelper_White_XiGu_01_C"] = 1000.0,
      ["BP_Monster_HuaShan_NpcHelper_White_XiGu_02_C"] = 1000.0,
      ["BP_Monster_HuaShan_NpcHelper_White_XiGu_03_C"] = 1000.0,
      ["BP_Monster_HuaShan_RedTroop_Soldier_C"] = 1000.0,
      ["BP_Monster_HuaShan_TwinSword_BuMieXiaDan_HJ_C"] = 1000.0,
      ["BP_Monster_HuaShan_TwinSword_BuMieXiaDan_ZDDY_C"] = 1000.0,
      ["BP_Monster_HuaShan_TwinSword_C"] = 1000.0,
      ["BP_Monster_HuaShan_TwinSword_NpcHelper_PangZhen_C"] = 1000.0,
      ["BP_Monster_HuaShan_TwinSword_Summon_C"] = 1000.0,
      ["BP_Monster_HuaShan_White_C"] = 1000.0,
    },
    displayAsset = "/HuaShira/Characters/Monster/HuaShan/HuaShan.HuaShan",
    idlePose = "/HuaShira/Characters/Monster/HuaShan/Anim/Locomotion/HuaShan_Battle_Idle.HuaShan_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r_Socket", asset="/HuaShira/Weapon/Monster/HuaShan/HuaShan_Weapon.HuaShan_Weapon", parent="body", socket="weapon_r_Socket" },
      },
      {
        { name="weapon_r_Socket", asset="/HuaShira/Weapon/Monster/HuaShan/HuaShan_Weapon.HuaShan_Weapon", parent="body", socket="weapon_r_Socket", materials={ [0]="/Game/PBZContent/Characters/NPC/Songxiaowu/Material/MI_NPC_Songxiaowu_Sword_JianOu.MI_NPC_Songxiaowu_Sword_JianOu" } },
      },
      {
        { name="weapon_r", asset="/HuaShira/Weapon/Monster/HuaShan/HuaShan_Weapon.HuaShan_Weapon", parent="body", socket="weapon_r" },
        { name="weapon_l", asset="/HuaShira/Weapon/Monster/HuaShan/HuaShan_Weapon.HuaShan_Weapon", parent="body", socket="weapon_l" },
      },
    },
    weaponSet = 1,
    variantWeaponSet = {
      ["BP_Monster_HuaShan_JianOu_C"] = 2,
      ["BP_Monster_HuaShan_Normal_Red_C"] = 2,
      ["BP_Monster_HuaShan_RedTroop_BigBro_C"] = 2,
      ["BP_Monster_HuaShan_TwinSword_BuMieXiaDan_HJ_C"] = 3,
      ["BP_Monster_HuaShan_TwinSword_BuMieXiaDan_ZDDY_C"] = 3,
      ["BP_Monster_HuaShan_TwinSword_C"] = 3,
      ["BP_Monster_HuaShan_TwinSword_NpcHelper_PangZhen_C"] = 3,
      ["BP_Monster_HuaShan_TwinSword_Summon_C"] = 3,
    },
    variants = {
      ["BP_Monster_HuaShan_RedTroop_BigBro_C"] = {
        appearance = { scale={ X=1.1, Y=1.1, Z=1.1 }, materials={ [1]="/Game/PBZContent/Characters/Monster/HuaShan_Red/Material/MI_Monster_HuaShan_Red_Hair_White.MI_Monster_HuaShan_Red_Hair_White" } },
        displayAsset = "/HuaShira/Characters/Monster/HuaShan/HuaShan_Red.HuaShan_Red",
        displayParts = {
        },
        idlePose = "/HuaShira/Characters/Monster/HuaShan/Anim/Locomotion/HuaShan_Battle_Idle.HuaShan_Battle_Idle",
        moves = {
          { name = "红色队伍 · 大哥标识 · 技能 · 08 · 01", kind = "normal", mult = 1.0, pressure = 1, weight = 9999, costShare = 0, duration = 4.3, impactSeconds = 2.676, pose = {asset="/HuaShira/Characters/Monster/HuaShan/Anim/RedTroop/Retarget/RedTroop_BigBro_Skill_04_BanBen2.RedTroop_BigBro_Skill_04_BanBen2", start=2.396, impact=2.676, finish=2.936}, shieldImpact = "contact", hitWindows = {2.6760,2.7861} },
          { name = "攻击正手中斩", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 2.27, impactSeconds = 0.459, pose = {asset="/HuaShira/Characters/Monster/HuaShan/Anim/HuaShan_MiddleAttack_01.HuaShan_MiddleAttack_01", start=0.179, impact=0.459, finish=0.719}, shieldImpact = "contact", hitWindows = {0.4589,0.6121} },
          { name = "队伍 · 眼部 · 特殊攻击 · G分支", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 3.21, impactSeconds = 1.908, pose = {asset="/HuaShira/Characters/Monster/HuaShan/Anim/Troops/SpecialAttack/G/HuaShan_Troop_Eye_SpecialAttack_G.HuaShan_Troop_Eye_SpecialAttack_G", start=1.628, impact=1.908, finish=2.168}, shieldImpact = "contact", hitWindows = {1.9085,2.0970} },
          { name = "特殊攻击突击后撤", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 3.27, impactSeconds = 0.645, pose = {asset="/HuaShira/Characters/Monster/HuaShan/Anim/HuaShan_SpecialAttack_06.HuaShan_SpecialAttack_06", start=0.365, impact=0.645, finish=0.905}, shieldImpact = "contact", hitWindows = {0.6445,0.7977} },
        },
      },
      ["BP_Monster_HuaShan_Normal_White_C"] = {
        moves = {
          { name = "反手重斩", kind = "normal", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0, duration = 3.0, impactSeconds = 1.162, pose = {asset="/HuaShira/Characters/Monster/HuaShan/Anim/HuaShan_HeavyAttack_04.HuaShan_HeavyAttack_04", start=0.882, impact=1.162, finish=1.422}, shieldImpact = "contact", travelCm = 65.09 },
          { name = "刺", kind = "special", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0.3, duration = 3.57, impactSeconds = 1.146, pose = {asset="/HuaShira/Characters/Monster/HuaShan/Anim/HuaShan_HeavyAttack_03.HuaShan_HeavyAttack_03", start=0.866, impact=1.146, finish=1.406}, shieldImpact = "contact", travelCm = 36.66 },
          { name = "左闪攻击", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.3, duration = 2.83, impactSeconds = 1.038, pose = {asset="/HuaShira/Characters/Monster/HuaShan/Anim/HuaShan_SpecialAttack_07.HuaShan_SpecialAttack_07", start=0.758, impact=1.038, finish=1.298}, shieldImpact = "contact", travelCm = 256.92 },
          { name = "二连", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.2, duration = 3.27, impactSeconds = 0.787, pose = {asset="/HuaShira/Characters/Monster/HuaShan/Anim/HuaShan_SpecialAttack_01.HuaShan_SpecialAttack_01", start=0.507, impact=0.787, finish=1.047}, shieldImpact = "contact", travelCm = 14.95 },
        },
      },
    },
    moves = {
      { name = "技能 PowerAttack跳斩", kind = "normal", mult = 1.4, pressure = 1.4, weight = 100, costShare = 0, duration = 2.4, impactSeconds = 0.922, pose = {asset="/HuaShira/Characters/Monster/HuaShan/Anim/Retarget/Hun_Double/HuaShan_TwinSword_BaiShanDual_Attack_AAABB.HuaShan_TwinSword_BaiShanDual_Attack_AAABB", start=0.642, impact=0.922, finish=1.182}, shieldImpact = "contact", hitWindows = {0.9221,1.0680} },
      { name = "特殊攻击刺", kind = "special", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0.3, duration = 3.57, impactSeconds = 1.146, pose = {asset="/HuaShira/Characters/Monster/HuaShan/Anim/HuaShan_HeavyAttack_03.HuaShan_HeavyAttack_03", start=0.866, impact=1.146, finish=1.406}, shieldImpact = "contact", travelCm = 36.66, hitWindows = {1.1458,1.2990} },
      { name = "特殊攻击左闪攻击", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 2.83, impactSeconds = 1.038, pose = {asset="/HuaShira/Characters/Monster/HuaShan/Anim/HuaShan_SpecialAttack_07.HuaShan_SpecialAttack_07", start=0.758, impact=1.038, finish=1.298}, shieldImpact = "contact", travelCm = 256.92, hitWindows = {1.0384,1.1916} },
      { name = "左闪攻击", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 2.83, impactSeconds = 1.038, pose = {asset="/HuaShira/Characters/Monster/HuaShan/Anim/HuaShan_SpecialAttack_07.HuaShan_SpecialAttack_07", start=0.758, impact=1.038, finish=1.298}, shieldImpact = "contact", hitWindows = {1.0384,1.1916} },
    },
  },
  ["036_SpearMan"] = {
    name = "紫衣刀卫 / 无面枪兵队长 / 无面枪骑兵 / 无面枪兵",
    actors = { "BP_Monster_SpearMan_Base_C", "BP_Monster_SpearMan_Purple_C", "BP_Monster_SpearMan_Purple_BuMieXiaDan_HJ_C", "BP_Monster_SpearMan_Purple_BuMieXiaDan_ZDDY_C", "BP_Monster_SpearMan_Purple_CaptainDH_C", "BP_Monster_SpearMan_Spear_Blue_C", "BP_Monster_SpearMan_Spear_Blue_Rider_C", "BP_Monster_SpearMan_Spear_NpcHelper_PangZhen_01_C", "BP_Monster_SpearMan_Spear_NpcHelper_PangZhen_02_C", "BP_Monster_SpearMan_Spear_NpcHelper_XiGu_01_C", "BP_Monster_SpearMan_Spear_NpcHelper_XiGu_02_C", "BP_Monster_SpearMan_Spear_NpcHelper_XiGu_03_C", "BP_Monster_SpearMan_Spear_NpcHelper_XiGu_04_C", "BP_Monster_SpearMan_Spear_NpcHelper_XiGu_05_C", "BP_Monster_SpearMan_Spear_White_C", "BP_Monster_SpearMan_Spear_White_Tutorial_C" },
    capsules = {
      ["BP_Monster_SpearMan_Base_C"] = {radius=42, height=110},
      ["BP_Monster_SpearMan_Purple_BuMieXiaDan_HJ_C"] = {radius=42, height=130},
      ["BP_Monster_SpearMan_Purple_BuMieXiaDan_ZDDY_C"] = {radius=42, height=130},
      ["BP_Monster_SpearMan_Purple_C"] = {radius=42, height=130},
      ["BP_Monster_SpearMan_Purple_CaptainDH_C"] = {radius=42, height=130},
      ["BP_Monster_SpearMan_Spear_Blue_C"] = {radius=42, height=110},
      ["BP_Monster_SpearMan_Spear_Blue_Rider_C"] = {radius=42, height=110},
      ["BP_Monster_SpearMan_Spear_NpcHelper_PangZhen_01_C"] = {radius=42, height=110},
      ["BP_Monster_SpearMan_Spear_NpcHelper_PangZhen_02_C"] = {radius=42, height=110},
      ["BP_Monster_SpearMan_Spear_NpcHelper_XiGu_01_C"] = {radius=42, height=110},
      ["BP_Monster_SpearMan_Spear_NpcHelper_XiGu_02_C"] = {radius=42, height=110},
      ["BP_Monster_SpearMan_Spear_NpcHelper_XiGu_03_C"] = {radius=42, height=110},
      ["BP_Monster_SpearMan_Spear_NpcHelper_XiGu_04_C"] = {radius=42, height=110},
      ["BP_Monster_SpearMan_Spear_NpcHelper_XiGu_05_C"] = {radius=42, height=110},
      ["BP_Monster_SpearMan_Spear_White_C"] = {radius=42, height=110},
      ["BP_Monster_SpearMan_Spear_White_Tutorial_C"] = {radius=42, height=110},
    },
    armorWear = {
      ["BP_Monster_SpearMan_Base_C"] = {contact=0.3},
      ["BP_Monster_SpearMan_Purple_BuMieXiaDan_HJ_C"] = {contact=3},
      ["BP_Monster_SpearMan_Purple_BuMieXiaDan_ZDDY_C"] = {contact=3},
      ["BP_Monster_SpearMan_Purple_C"] = {contact=3},
      ["BP_Monster_SpearMan_Purple_CaptainDH_C"] = {contact=3},
      ["BP_Monster_SpearMan_Spear_Blue_C"] = {contact=0.3},
      ["BP_Monster_SpearMan_Spear_Blue_Rider_C"] = {contact=0.3},
      ["BP_Monster_SpearMan_Spear_NpcHelper_PangZhen_01_C"] = {contact=0.3},
      ["BP_Monster_SpearMan_Spear_NpcHelper_PangZhen_02_C"] = {contact=0.3},
      ["BP_Monster_SpearMan_Spear_NpcHelper_XiGu_01_C"] = {contact=0.3},
      ["BP_Monster_SpearMan_Spear_NpcHelper_XiGu_02_C"] = {contact=0.3},
      ["BP_Monster_SpearMan_Spear_NpcHelper_XiGu_03_C"] = {contact=0.3},
      ["BP_Monster_SpearMan_Spear_NpcHelper_XiGu_04_C"] = {contact=0.3},
      ["BP_Monster_SpearMan_Spear_NpcHelper_XiGu_05_C"] = {contact=0.3},
      ["BP_Monster_SpearMan_Spear_White_C"] = {contact=0.3},
      ["BP_Monster_SpearMan_Spear_White_Tutorial_C"] = {contact=0.3},
    },
    lightningResistances = {
      ["BP_Monster_SpearMan_Base_C"] = {damage=-0.16},
      ["BP_Monster_SpearMan_Purple_BuMieXiaDan_HJ_C"] = {damage=-0.16},
      ["BP_Monster_SpearMan_Purple_BuMieXiaDan_ZDDY_C"] = {damage=-0.16},
      ["BP_Monster_SpearMan_Purple_C"] = {damage=-0.16},
      ["BP_Monster_SpearMan_Purple_CaptainDH_C"] = {damage=-0.16},
      ["BP_Monster_SpearMan_Spear_Blue_C"] = {damage=-0.16},
      ["BP_Monster_SpearMan_Spear_Blue_Rider_C"] = {damage=-0.16},
      ["BP_Monster_SpearMan_Spear_NpcHelper_PangZhen_01_C"] = {damage=-0.16},
      ["BP_Monster_SpearMan_Spear_NpcHelper_PangZhen_02_C"] = {damage=-0.16},
      ["BP_Monster_SpearMan_Spear_NpcHelper_XiGu_01_C"] = {damage=-0.16},
      ["BP_Monster_SpearMan_Spear_NpcHelper_XiGu_02_C"] = {damage=-0.16},
      ["BP_Monster_SpearMan_Spear_NpcHelper_XiGu_03_C"] = {damage=-0.16},
      ["BP_Monster_SpearMan_Spear_NpcHelper_XiGu_04_C"] = {damage=-0.16},
      ["BP_Monster_SpearMan_Spear_NpcHelper_XiGu_05_C"] = {damage=-0.16},
      ["BP_Monster_SpearMan_Spear_White_C"] = {damage=-0.16},
      ["BP_Monster_SpearMan_Spear_White_Tutorial_C"] = {damage=-0.16},
    },
    codexNames = {
      ["BP_Monster_SpearMan_Purple_C"] = "紫衣刀卫",
      ["BP_Monster_SpearMan_Spear_Blue_C"] = "无面枪兵队长",
      ["BP_Monster_SpearMan_Spear_Blue_Rider_C"] = "无面枪骑兵",
      ["BP_Monster_SpearMan_Spear_White_C"] = "无面枪兵",
    },
    codexIcons = {
      ["BP_Monster_SpearMan_Purple_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_SpearMan_Purple_w.T_BP_Monster_SpearMan_Purple_w",
      ["BP_Monster_SpearMan_Spear_Blue_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_SpearMan_Spear_Blue_w.T_BP_Monster_SpearMan_Spear_Blue_w",
      ["BP_Monster_SpearMan_Spear_Blue_Rider_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_SpearMan_Spear_Blue_Rider_w.T_BP_Monster_SpearMan_Spear_Blue_Rider_w",
      ["BP_Monster_SpearMan_Spear_White_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_SpearMan_Spear_White_w.T_BP_Monster_SpearMan_Spear_White_w",
    },
    remnantClasses = {
      ["/PBZCombatAsset/ActorData/Mobs/036_SpearMan/BP_Monster_SpearMan_Purple.BP_Monster_SpearMan_Purple_C"] = "紫衣刀卫",
      ["/PBZCombatAsset/ActorData/Mobs/036_SpearMan/BP_Monster_SpearMan_Spear_Blue.BP_Monster_SpearMan_Spear_Blue_C"] = "无面枪兵队长",
      ["/PBZCombatAsset/ActorData/Mobs/036_SpearMan/BP_Monster_SpearMan_Spear_Blue_Rider.BP_Monster_SpearMan_Spear_Blue_Rider_C"] = "无面枪骑兵",
      ["/PBZCombatAsset/ActorData/Mobs/036_SpearMan/BP_Monster_SpearMan_Spear_White.BP_Monster_SpearMan_Spear_White_C"] = "无面枪兵",
    },
    trainerRegions = {
      ["BP_Monster_SpearMan_Purple_C"] = "HouJie",
      ["BP_Monster_SpearMan_Spear_Blue_C"] = "PangZhen",
      ["BP_Monster_SpearMan_Spear_Blue_Rider_C"] = "PangZhen",
      ["BP_Monster_SpearMan_Spear_White_C"] = "XiGu",
    },
    hpBase = 2000,
    variantHp = {
      ["BP_Monster_SpearMan_Base_C"] = 1870.0,
      ["BP_Monster_SpearMan_Spear_Blue_C"] = 1870.0,
      ["BP_Monster_SpearMan_Spear_Blue_Rider_C"] = 1870.0,
      ["BP_Monster_SpearMan_Spear_NpcHelper_PangZhen_01_C"] = 1870.0,
      ["BP_Monster_SpearMan_Spear_NpcHelper_PangZhen_02_C"] = 1870.0,
      ["BP_Monster_SpearMan_Spear_NpcHelper_XiGu_01_C"] = 1870.0,
      ["BP_Monster_SpearMan_Spear_NpcHelper_XiGu_02_C"] = 1870.0,
      ["BP_Monster_SpearMan_Spear_NpcHelper_XiGu_03_C"] = 1870.0,
      ["BP_Monster_SpearMan_Spear_NpcHelper_XiGu_04_C"] = 1870.0,
      ["BP_Monster_SpearMan_Spear_NpcHelper_XiGu_05_C"] = 1870.0,
      ["BP_Monster_SpearMan_Spear_White_C"] = 1210.0,
      ["BP_Monster_SpearMan_Spear_White_Tutorial_C"] = 1700.0,
    },
    qiBase = 1100.0,
    variantQi = {
      ["BP_Monster_SpearMan_Spear_White_C"] = 800.0,
    },
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 1000.0,
    variantInfliction = {
      ["BP_Monster_SpearMan_Spear_White_Tutorial_C"] = 1200.0,
    },
    displayAsset = "/HuaShira/Characters/Monster/SpearMan/SpearMan_Purple.SpearMan_Purple",
    idlePose = "/HuaShira/Characters/Monster/SpearMan/Anim/SpearMan_Battle_Idle.SpearMan_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r_Socket", asset="/HuaShira/Weapon/Monster/Spear/SpearMan_Weapon_Knife.SpearMan_Weapon_Knife", parent="body", socket="weapon_r_Socket", scale3D={ X=1, Y=1, Z=1.1 } },
      },
      {
        { name="weapon_r_Socket", asset="/HuaShira/Weapon/Monster/Spear/SpearMan_Weapon.SpearMan_Weapon", parent="body", socket="weapon_r_Socket" },
      },
    },
    weaponSet = 1,
    variantWeaponSet = {
      ["BP_Monster_SpearMan_Base_C"] = 2,
      ["BP_Monster_SpearMan_Spear_Blue_C"] = 2,
      ["BP_Monster_SpearMan_Spear_Blue_Rider_C"] = 2,
      ["BP_Monster_SpearMan_Spear_NpcHelper_PangZhen_01_C"] = 2,
      ["BP_Monster_SpearMan_Spear_NpcHelper_PangZhen_02_C"] = 2,
      ["BP_Monster_SpearMan_Spear_NpcHelper_XiGu_01_C"] = 2,
      ["BP_Monster_SpearMan_Spear_NpcHelper_XiGu_02_C"] = 2,
      ["BP_Monster_SpearMan_Spear_NpcHelper_XiGu_03_C"] = 2,
      ["BP_Monster_SpearMan_Spear_NpcHelper_XiGu_04_C"] = 2,
      ["BP_Monster_SpearMan_Spear_NpcHelper_XiGu_05_C"] = 2,
      ["BP_Monster_SpearMan_Spear_White_C"] = 2,
      ["BP_Monster_SpearMan_Spear_White_Tutorial_C"] = 2,
    },
    variants = {
      ["BP_Monster_SpearMan_Spear_White_C"] = {
        displayAsset = "/HuaShira/Characters/Monster/SpearMan/SkinParts/SpearMan_White/SpearManWhite_Body.SpearManWhite_Body",
        displayParts = {
        },
        idlePose = "/HuaShira/Characters/Monster/SpearMan/Anim/SpearMan_Battle_Idle.SpearMan_Battle_Idle",
        moves = {
          { name = "转身重砍2", kind = "normal", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0, duration = 3.47, impactSeconds = 1.176, pose = {asset="/HuaShira/Characters/Monster/SpearMan/Anim/SpearMan_SpecialAttack_08.SpearMan_SpecialAttack_08", start=0.896, impact=1.176, finish=1.436}, shieldImpact = "contact", travelCm = 63.4 },
          { name = "转身砍", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.3, duration = 3.7, impactSeconds = 1.258, pose = {asset="/HuaShira/Characters/Monster/SpearMan/Anim/SpearMan_SpecialAttack_09_BanBen2.SpearMan_SpecialAttack_09_BanBen2", start=0.978, impact=1.258, finish=1.518}, shieldImpact = "contact", travelCm = 25.71 },
          { name = "左闪攻击", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.3, duration = 4.4, impactSeconds = 1.0, pose = {asset="/HuaShira/Characters/Monster/SpearMan/Anim/SpearMan_SpecialAttack_06.SpearMan_SpecialAttack_06", start=0.720, impact=1.000, finish=1.260}, shieldImpact = "contact", travelCm = 170.65 },
          { name = "快速连戳", kind = "special", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0.3, duration = 4.07, impactSeconds = 0.697, pose = {asset="/HuaShira/Characters/Monster/SpearMan/Anim/SpearMan_SpecialSkill_02.SpearMan_SpecialSkill_02", start=0.417, impact=0.697, finish=0.957}, shieldImpact = "contact", travelCm = 29.07 },
        },
      },
    },
    moves = {
      { name = "跑动攻击2", kind = "normal", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0, duration = 2.35, impactSeconds = 0.687, pose = {asset="/HuaShira/Characters/Monster/SpearMan_Ride/SpearMan_Ride/Anim/SpearMan_Ride_Skill_11.SpearMan_Ride_Skill_11", start=1.257, impact=1.537, finish=1.797}, shieldImpact = "contact", hitWindows = {0.6870,0.8465} },
      { name = "下扫前冲脱离", kind = "special", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0.3, duration = 2.57, impactSeconds = 0.999, pose = {asset="/HuaShira/Characters/Monster/SpearMan_Ride/SpearMan_Ride/Anim/SpearMan_Ride_Skill_05.SpearMan_Ride_Skill_05", start=1.119, impact=1.399, finish=1.659}, shieldImpact = "contact", hitWindows = {0.9991,1.1586} },
      { name = "横扫前冲脱离", kind = "special", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0.3, duration = 3.33, impactSeconds = 0.925, pose = {asset="/HuaShira/Characters/Monster/SpearMan_Ride/SpearMan_Ride/Anim/SpearMan_Ride_Skill_15.SpearMan_Ride_Skill_15", start=0.645, impact=0.925, finish=1.185}, shieldImpact = "contact", hitWindows = {0.9251,1.0846} },
      { name = "强力突进转圈横扫", kind = "special", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0.3, duration = 3.67, impactSeconds = 1.517, pose = {asset="/HuaShira/Characters/Monster/SpearMan_Ride/SpearMan_Ride/Anim/SpearMan_Ride_Skill_06.SpearMan_Ride_Skill_06", start=1.237, impact=1.517, finish=1.777}, shieldImpact = "contact", hitWindows = {1.5168,1.6335} },
    },
  },
  ["037_GuiChai"] = {
    name = "鬼差火枪手 / 鬼差 / 野火鬼差 / 鬼差火枪骑兵 / 鬼差骑兵",
    actors = { "BP_Monster_GuiChai_Black_Gun_C", "BP_Monster_GuiChai_Black_Gun_AutoGolden_C", "BP_Monster_GuiChai_Black_Gun_AutoIron_C", "BP_Monster_GuiChai_Black_TwinBlade_C", "BP_Monster_GuiChai_Black_TwinBlade_AutoGolden_C", "BP_Monster_GuiChai_Black_TwinBlade_AutoIron_C", "BP_Monster_GuiChai_Red_TwinBlade_C", "BP_Monster_GuiChai_Black_Gun_Rider_C", "BP_Monster_GuiChai_Black_TwinBlade_Rider_C", "BP_Monster_GuiChai_Black_Gun_Rider_HorseCartCombat_L_C", "BP_Monster_GuiChai_Black_Gun_Rider_HorseCartCombat_R_C", "BP_Monster_GuiChai_Black_TwinBlade_HorseCartCombat_C", "BP_Monster_GuiChai_Black_TwinBlade_Rider_HorseCartCombat_L_C", "BP_Monster_GuiChai_Black_TwinBlade_Rider_HorseCartCombat_R_C", "BP_Monster_GuiChai_Base_C" },
    capsules = {
      ["BP_Monster_GuiChai_Black_TwinBlade_HorseCartCombat_C"] = {radius=70, height=96},
    },
    armorWear = {
      ["BP_Monster_GuiChai_Black_Gun_AutoGolden_C"] = {contact=0.2},
      ["BP_Monster_GuiChai_Black_Gun_AutoIron_C"] = {contact=0.2},
      ["BP_Monster_GuiChai_Black_Gun_C"] = {contact=0.2},
      ["BP_Monster_GuiChai_Black_Gun_Rider_C"] = {contact=0.2},
      ["BP_Monster_GuiChai_Black_Gun_Rider_HorseCartCombat_L_C"] = {contact=0.2},
      ["BP_Monster_GuiChai_Black_Gun_Rider_HorseCartCombat_R_C"] = {contact=0.2},
      ["BP_Monster_GuiChai_Black_TwinBlade_AutoGolden_C"] = {contact=0.3},
      ["BP_Monster_GuiChai_Black_TwinBlade_AutoIron_C"] = {contact=0.3},
      ["BP_Monster_GuiChai_Black_TwinBlade_C"] = {contact=0.3},
      ["BP_Monster_GuiChai_Black_TwinBlade_HorseCartCombat_C"] = {contact=0.3},
      ["BP_Monster_GuiChai_Black_TwinBlade_Rider_C"] = {contact=0.3},
      ["BP_Monster_GuiChai_Black_TwinBlade_Rider_HorseCartCombat_L_C"] = {contact=0.3},
      ["BP_Monster_GuiChai_Black_TwinBlade_Rider_HorseCartCombat_R_C"] = {contact=0.3},
      ["BP_Monster_GuiChai_Red_TwinBlade_C"] = {contact=0.3},
    },
    lightningResistances = {
      ["BP_Monster_GuiChai_Black_Gun_AutoGolden_C"] = {damage=0.3},
      ["BP_Monster_GuiChai_Black_Gun_AutoIron_C"] = {damage=0.3},
      ["BP_Monster_GuiChai_Black_Gun_C"] = {damage=0.3},
      ["BP_Monster_GuiChai_Black_Gun_Rider_C"] = {damage=0.3},
      ["BP_Monster_GuiChai_Black_Gun_Rider_HorseCartCombat_L_C"] = {damage=0.3},
      ["BP_Monster_GuiChai_Black_Gun_Rider_HorseCartCombat_R_C"] = {damage=0.3},
      ["BP_Monster_GuiChai_Black_TwinBlade_AutoGolden_C"] = {damage=0.3},
      ["BP_Monster_GuiChai_Black_TwinBlade_AutoIron_C"] = {damage=0.3},
      ["BP_Monster_GuiChai_Black_TwinBlade_C"] = {damage=0.3},
      ["BP_Monster_GuiChai_Black_TwinBlade_HorseCartCombat_C"] = {damage=0.3},
      ["BP_Monster_GuiChai_Black_TwinBlade_Rider_C"] = {damage=0.3},
      ["BP_Monster_GuiChai_Black_TwinBlade_Rider_HorseCartCombat_L_C"] = {damage=0.3},
      ["BP_Monster_GuiChai_Black_TwinBlade_Rider_HorseCartCombat_R_C"] = {damage=0.3},
      ["BP_Monster_GuiChai_Red_TwinBlade_C"] = {damage=0.3},
    },
    codexNames = {
      ["BP_Monster_GuiChai_Black_Gun_C"] = "鬼差火枪手",
      ["BP_Monster_GuiChai_Black_Gun_Rider_HorseCartCombat_L_C"] = "鬼差火枪骑兵",
      ["BP_Monster_GuiChai_Black_TwinBlade_C"] = "鬼差",
      ["BP_Monster_GuiChai_Black_TwinBlade_Rider_HorseCartCombat_L_C"] = "鬼差骑兵",
      ["BP_Monster_GuiChai_Red_TwinBlade_C"] = "野火鬼差",
    },
    codexIcons = {
      ["BP_Monster_GuiChai_Black_Gun_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_GuiChai_Black_Gun_w.T_BP_Monster_GuiChai_Black_Gun_w",
      ["BP_Monster_GuiChai_Black_Gun_Rider_HorseCartCombat_L_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_GuiChai_Black_Gun_Rider_HorseCartCombat_L_w.T_BP_Monster_GuiChai_Black_Gun_Rider_HorseCartCombat_L_w",
      ["BP_Monster_GuiChai_Black_TwinBlade_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_GuiChai_Black_TwinBlade_w.T_BP_Monster_GuiChai_Black_TwinBlade_w",
      ["BP_Monster_GuiChai_Black_TwinBlade_Rider_HorseCartCombat_L_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_GuiChai_Black_TwinBlade_Rider_HorseCartComb_P_Monster_GuiChai_Black_TwinBlade_Rider_HorseCartCombat_w.T_BP_Monster_GuiChai_Black_TwinBlade_Rider_HorseCartComb_P_Monster_GuiChai_Black_TwinBlade_Rider_HorseCartCombat_w",
      ["BP_Monster_GuiChai_Red_TwinBlade_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_GuiChai_Red_TwinBlade_w.T_BP_Monster_GuiChai_Red_TwinBlade_w",
    },
    remnantClasses = {
      ["/PBZCombatAsset/ActorData/Mobs/037_GuiChai/Blueprints/BP_Monster_GuiChai_Black_Gun.BP_Monster_GuiChai_Black_Gun_C"] = "鬼差火枪手",
      ["/PBZCombatAsset/ActorData/Mobs/037_GuiChai/Blueprints/BP_Monster_GuiChai_Black_TwinBlade.BP_Monster_GuiChai_Black_TwinBlade_C"] = "鬼差",
      ["/PBZCombatAsset/ActorData/Mobs/037_GuiChai/Blueprints/BP_Monster_GuiChai_Red_TwinBlade.BP_Monster_GuiChai_Red_TwinBlade_C"] = "野火鬼差",
      ["/PBZCombatAsset/ActorData/Mobs/037_GuiChai/Blueprints/Rider/HorseCartCombat/BP_Monster_GuiChai_Black_Gun_Rider_HorseCartCombat_L.BP_Monster_GuiChai_Black_Gun_Rider_HorseCartCombat_L_C"] = "鬼差火枪骑兵",
      ["/PBZCombatAsset/ActorData/Mobs/037_GuiChai/Blueprints/Rider/HorseCartCombat/BP_Monster_GuiChai_Black_TwinBlade_Rider_HorseCartCombat_L.BP_Monster_GuiChai_Black_TwinBlade_Rider_HorseCartCombat_L_C"] = "鬼差骑兵",
    },
    trainerRegions = {
      ["BP_Monster_GuiChai_Black_Gun_C"] = "PangZhen",
      ["BP_Monster_GuiChai_Black_TwinBlade_C"] = "XiGu",
      ["BP_Monster_GuiChai_Red_TwinBlade_C"] = "HouJie",
      ["BP_Monster_GuiChai_Black_Gun_Rider_HorseCartCombat_L_C"] = "ZhuLinGuWu",
      ["BP_Monster_GuiChai_Black_TwinBlade_Rider_HorseCartCombat_L_C"] = "ZhuLinGuWu",
    },
    hpBase = 550,
    variantHp = {
      ["BP_Monster_GuiChai_Black_TwinBlade_AutoGolden_C"] = 1100.0,
      ["BP_Monster_GuiChai_Black_TwinBlade_AutoIron_C"] = 1100.0,
      ["BP_Monster_GuiChai_Black_TwinBlade_C"] = 1100.0,
      ["BP_Monster_GuiChai_Black_TwinBlade_HorseCartCombat_C"] = 2300.0,
      ["BP_Monster_GuiChai_Black_TwinBlade_Rider_C"] = 1100.0,
      ["BP_Monster_GuiChai_Black_TwinBlade_Rider_HorseCartCombat_L_C"] = 1100.0,
      ["BP_Monster_GuiChai_Black_TwinBlade_Rider_HorseCartCombat_R_C"] = 1100.0,
      ["BP_Monster_GuiChai_Red_TwinBlade_C"] = 1100.0,
    },
    qiBase = 400.0,
    variantQi = {
      ["BP_Monster_GuiChai_Base_C"] = 0,
      ["BP_Monster_GuiChai_Black_Gun_Rider_HorseCartCombat_L_C"] = 100.0,
      ["BP_Monster_GuiChai_Black_Gun_Rider_HorseCartCombat_R_C"] = 100.0,
      ["BP_Monster_GuiChai_Black_TwinBlade_AutoGolden_C"] = 900.0,
      ["BP_Monster_GuiChai_Black_TwinBlade_AutoIron_C"] = 900.0,
      ["BP_Monster_GuiChai_Black_TwinBlade_C"] = 900.0,
      ["BP_Monster_GuiChai_Black_TwinBlade_HorseCartCombat_C"] = 1000.0,
      ["BP_Monster_GuiChai_Black_TwinBlade_Rider_C"] = 900.0,
      ["BP_Monster_GuiChai_Black_TwinBlade_Rider_HorseCartCombat_L_C"] = 800.0,
      ["BP_Monster_GuiChai_Black_TwinBlade_Rider_HorseCartCombat_R_C"] = 800.0,
      ["BP_Monster_GuiChai_Red_TwinBlade_C"] = 900.0,
    },
    pressureBase = 100.0,
    variantPressure = {
      ["BP_Monster_GuiChai_Base_C"] = 0,
      ["BP_Monster_GuiChai_Black_TwinBlade_Rider_HorseCartCombat_L_C"] = 75.0,
      ["BP_Monster_GuiChai_Black_TwinBlade_Rider_HorseCartCombat_R_C"] = 75.0,
    },
    attackBase = 100.0,
    variantAttack = {
      ["BP_Monster_GuiChai_Base_C"] = 0,
      ["BP_Monster_GuiChai_Black_TwinBlade_Rider_HorseCartCombat_L_C"] = 75.0,
      ["BP_Monster_GuiChai_Black_TwinBlade_Rider_HorseCartCombat_R_C"] = 75.0,
    },
    inflictionBase = 1000.0,
    variantInfliction = {
      ["BP_Monster_GuiChai_Base_C"] = 0,
    },
    displayAsset = "/HuaShira/Characters/Monster/GuiChai_Black/SkinParts/GuiChai_Black_Body.GuiChai_Black_Body",
    idlePose = "/HuaShira/Characters/Monster/GuiChai_Black/Anim/GuiChai_Black_Battle_Idle.GuiChai_Black_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r", asset="/HuaShira/Weapon/Monster/GuiChai/GuiChai_Black_Gun.GuiChai_Black_Gun", parent="body", socket="weapon_r" },
      },
      {
        { name="weapon_r", asset="/HuaShira/Weapon/Monster/GuiChai/GuiChai_Black_Knife.GuiChai_Black_Knife", parent="body", socket="weapon_r", scale3D={ X=1.7, Y=1.7, Z=1.7 } },
      },
      {
        { name="weapon_r", asset="/HuaShira/Weapon/Monster/GuiChai/GuiChai_Black_Knife.GuiChai_Black_Knife", parent="body", socket="weapon_r", materials={ [0]="/Game/PBZContent/Characters/EliteMonster/BlueMan/Material/MI_EliteMonster_BlueMan_DoubleBlade_V01.MI_EliteMonster_BlueMan_DoubleBlade_V01" }, scale3D={ X=1.7, Y=1.7, Z=1.7 } },
      },
      {
        { name="weapon_r", asset="/HuaShira/Weapon/Monster/GuiChai/GuiChai_Black_Knife.GuiChai_Black_Knife", parent="body", socket="weapon_r" },
      },
    },
    weaponSet = 1,
    variantWeaponSet = {
      ["BP_Monster_GuiChai_Black_TwinBlade_AutoGolden_C"] = 2,
      ["BP_Monster_GuiChai_Black_TwinBlade_AutoIron_C"] = 2,
      ["BP_Monster_GuiChai_Black_TwinBlade_C"] = 2,
      ["BP_Monster_GuiChai_Black_TwinBlade_HorseCartCombat_C"] = 4,
      ["BP_Monster_GuiChai_Black_TwinBlade_Rider_C"] = 2,
      ["BP_Monster_GuiChai_Black_TwinBlade_Rider_HorseCartCombat_L_C"] = 2,
      ["BP_Monster_GuiChai_Black_TwinBlade_Rider_HorseCartCombat_R_C"] = 2,
      ["BP_Monster_GuiChai_Red_TwinBlade_C"] = 3,
    },
    displayParts = {
      { name="meshhead", asset="/HuaShira/Characters/Monster/GuiChai_Black/SkinParts/GuiChai_Black_Head.GuiChai_Black_Head", parent="body" },
      { name="CA_GuiChai_Black_Cloth02", asset="/HuaShira/Characters/Monster/GuiChai_Black/SkinParts/CA_GuiChai_Black_Cloth02.CA_GuiChai_Black_Cloth02", parent="body", cloth=true },
      { name="CA_GuiChai_Black_Cloth01", asset="/HuaShira/Characters/Monster/GuiChai_Black/SkinParts/CA_GuiChai_Black_Cloth01.CA_GuiChai_Black_Cloth01", parent="body", cloth=true },
    },
    moves = {
      { name = "攻击反手重斩", kind = "normal", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0, duration = 2.87, impactSeconds = 0.808, pose = {asset="/HuaShira/Characters/Monster/GuiChai_Black/Anim/GuiChai_Black_HeavyAttack_01.GuiChai_Black_HeavyAttack_01", start=0.528, impact=0.808, finish=1.068}, shieldImpact = "contact", travelCm = 24.77, hitWindows = {0.8078,0.9278} },
      { name = "特殊攻击突进跳斩", kind = "special", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0.4, duration = 3.57, impactSeconds = 1.043, pose = {asset="/HuaShira/Characters/Monster/GuiChai_Black/Anim/GuiChai_Black_SpecialAttack_02.GuiChai_Black_SpecialAttack_02", start=0.763, impact=1.043, finish=1.303}, shieldImpact = "contact", travelCm = 111.17, hitWindows = {1.0427,1.1927} },
      { name = "特殊攻击转身跳劈", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 3.93, impactSeconds = 0.794, pose = {asset="/HuaShira/Characters/Monster/GuiChai_Black/Anim/GuiChai_Black_SpecialSkill_01_D.GuiChai_Black_SpecialSkill_01_D", start=1.714, impact=1.994, finish=2.254}, shieldImpact = "contact", travelCm = 71.26, hitWindows = {0.7937,0.8537} },
      { name = "特殊攻击回旋斩", kind = "special", mult = 0.7, pressure = 0.7, weight = 100, costShare = 0.2, duration = 3.77, impactSeconds = 0.236, pose = {asset="/HuaShira/Characters/Monster/GuiChai_Black/Anim/GuiChai_Black_SpecialAttack_01_BanBen1.GuiChai_Black_SpecialAttack_01_BanBen1", start=0.000, impact=0.236, finish=0.496}, shieldImpact = "contact", travelCm = 17.6, hitWindows = {0.2356,0.3356,0.7755,0.8602} },
    },
  },
  ["038_AquaKiller"] = {
    name = "水行潜者 / 长刀水行潜者 / 雪隐潜者",
    actors = { "BP_Monster_AquaKiller_Base_C", "BP_Monster_AquaKiller_YuCha_C", "BP_Monster_AquaKiller_ZhaoDao_C", "BP_Monster_SnowKiller_Sickle_C" },
    capsules = {
      ["BP_Monster_AquaKiller_YuCha_C"] = {radius=67.6, height=124.8},
      ["BP_Monster_AquaKiller_ZhaoDao_C"] = {radius=54.6, height=124.8},
      ["BP_Monster_SnowKiller_Sickle_C"] = {radius=54.6, height=124.8},
    },
    armorWear = {
      ["BP_Monster_AquaKiller_YuCha_C"] = {contact=0.3},
      ["BP_Monster_AquaKiller_ZhaoDao_C"] = {contact=3},
      ["BP_Monster_SnowKiller_Sickle_C"] = {contact=0.3},
    },
    bloodResistances = {
      ["BP_Monster_AquaKiller_YuCha_C"] = {small=-0.16},
      ["BP_Monster_AquaKiller_ZhaoDao_C"] = {small=-0.16},
      ["BP_Monster_SnowKiller_Sickle_C"] = {small=-0.16},
    },
    frostResistances = {
      ["BP_Monster_AquaKiller_YuCha_C"] = {ice=-0.3, duration=-0.3},
      ["BP_Monster_AquaKiller_ZhaoDao_C"] = {ice=-0.3, duration=-0.3},
      ["BP_Monster_SnowKiller_Sickle_C"] = {ice=0.6, duration=0.6},
    },
    lightningResistances = {
      ["BP_Monster_AquaKiller_YuCha_C"] = {damage=-0.3},
      ["BP_Monster_AquaKiller_ZhaoDao_C"] = {damage=-0.3},
      ["BP_Monster_SnowKiller_Sickle_C"] = {damage=-0.16},
    },
    poisonResistances = {
      ["BP_Monster_AquaKiller_YuCha_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_AquaKiller_ZhaoDao_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_SnowKiller_Sickle_C"] = {damage=0.6, buildup=0.6},
    },
    codexNames = {
      ["BP_Monster_AquaKiller_YuCha_C"] = "水行潜者",
      ["BP_Monster_AquaKiller_ZhaoDao_C"] = "长刀水行潜者",
      ["BP_Monster_SnowKiller_Sickle_C"] = "雪隐潜者",
    },
    codexIcons = {
      ["BP_Monster_AquaKiller_YuCha_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_AquaKiller_YuCha_w.T_BP_Monster_AquaKiller_YuCha_w",
      ["BP_Monster_AquaKiller_ZhaoDao_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_AquaKiller_ZhaoDao_w.T_BP_Monster_AquaKiller_ZhaoDao_w",
      ["BP_Monster_SnowKiller_Sickle_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_SnowKiller_Sickle_w.T_BP_Monster_SnowKiller_Sickle_w",
    },
    remnantClasses = {
      ["/PBZCombatAsset/ActorData/Mobs/038_AquaKiller/BP_Monster_AquaKiller_YuCha.BP_Monster_AquaKiller_YuCha_C"] = "水行潜者",
      ["/PBZCombatAsset/ActorData/Mobs/038_AquaKiller/BP_Monster_AquaKiller_ZhaoDao.BP_Monster_AquaKiller_ZhaoDao_C"] = "长刀水行潜者",
      ["/PBZCombatAsset/ActorData/Mobs/038_AquaKiller/BP_Monster_SnowKiller_Sickle.BP_Monster_SnowKiller_Sickle_C"] = "雪隐潜者",
    },
    trainerRegions = {
      ["BP_Monster_AquaKiller_YuCha_C"] = "MeiGuHu",
      ["BP_Monster_AquaKiller_ZhaoDao_C"] = "MeiGuHu",
      ["BP_Monster_SnowKiller_Sickle_C"] = "MeiGuHu",
    },
    hpBase = 1700,
    qiBase = 1100.0,
    variantQi = {
      ["BP_Monster_AquaKiller_Base_C"] = 0,
    },
    pressureBase = 100.0,
    variantPressure = {
      ["BP_Monster_AquaKiller_Base_C"] = 0,
    },
    attackBase = 100.0,
    variantAttack = {
      ["BP_Monster_AquaKiller_Base_C"] = 0,
    },
    inflictionBase = 1000.0,
    variantInfliction = {
      ["BP_Monster_AquaKiller_Base_C"] = 0,
    },
    displayAsset = "/HuaShira/Characters/Monster/FishMan/FishMan_XueYin.FishMan_XueYin",
    idlePose = "/HuaShira/Characters/Monster/FishMan/Anim/Dao/FishMan_Dao_Battle_Idle.FishMan_Dao_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r_Socket", asset="/HuaShira/Weapon/Monster/FishMan/FishMan_YuCha.FishMan_YuCha", parent="body", socket="weapon_r_Socket", location={ X=4.518745e-08, Y=0, Z=14.33894 } },
      },
      {
        { name="weapon_r_Socket", asset="/HuaShira/Weapon/Monster/FishMan/FishMan_DiaoDao.FishMan_DiaoDao", parent="body", socket="weapon_r_Socket" },
      },
      {
        { name="weapon_r_Socket", asset="/HuaShira/Weapon/Monster/FishMan/FishMan_XueYin_Weapon.FishMan_XueYin_Weapon", parent="body", socket="weapon_r_Socket" },
      },
    },
    weaponSet = 1,
    variantWeaponSet = {
      ["BP_Monster_AquaKiller_ZhaoDao_C"] = 2,
      ["BP_Monster_SnowKiller_Sickle_C"] = 3,
    },
    moves = {
      { name = "红眼举刀重砍", kind = "normal", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0, duration = 3.33, impactSeconds = 1.097, pose = {asset="/HuaShira/Characters/Monster/FishMan/Anim/Dao/FishMan_Dao_SpecialAttack_02.FishMan_Dao_SpecialAttack_02", start=0.817, impact=1.097, finish=1.357}, shieldImpact = "contact", hitWindows = {1.0969,1.1969} },
      { name = "转身戳", kind = "special", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0.4, duration = 3.17, impactSeconds = 0.794, pose = {asset="/HuaShira/Characters/Monster/FishMan/Anim/YuCha/FishMan_YuCha_HeavyAttack_02.FishMan_YuCha_HeavyAttack_02", start=0.514, impact=0.794, finish=1.054}, shieldImpact = "contact", hitWindows = {0.7940,0.9940} },
      { name = "转身砍1", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 1.93, impactSeconds = 0.807, pose = {asset="/HuaShira/Characters/Monster/FishMan/Anim/XueYin/FishMan_XueYin_HeavyAttack_01.FishMan_XueYin_HeavyAttack_01", start=0.527, impact=0.807, finish=1.067}, shieldImpact = "contact", hitWindows = {0.8068,0.9568} },
      { name = "右横扫", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 2.07, impactSeconds = 0.696, pose = {asset="/HuaShira/Characters/Monster/FishMan/Anim/XueYin/FishMan_XueYin_MiddleAttack_02.FishMan_XueYin_MiddleAttack_02", start=0.416, impact=0.696, finish=0.956}, shieldImpact = "contact", hitWindows = {0.6961,0.8461} },
    },
  },
  ["039_GuiChai_White"] = {
    name = "白衣鬼差",
    actors = { "BP_Monster_GuiChai_White_C", "BP_Monster_GuiChai_White_AutoIron_C", "BP_Monster_GuiChai_White_Base_C", "BP_Monster_GuiChai_White_Golden_C", "BP_Monster_GuiChai_White_PangZhenBoss_C" },
    lightningResistances = {
      ["BP_Monster_GuiChai_White_AutoIron_C"] = {damage=0.3},
      ["BP_Monster_GuiChai_White_C"] = {damage=0.3},
      ["BP_Monster_GuiChai_White_Golden_C"] = {damage=0.3},
      ["BP_Monster_GuiChai_White_PangZhenBoss_C"] = {damage=0.3},
    },
    codexIcons = {
      ["BP_Monster_GuiChai_White_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_GuiChai_White_w.T_BP_Monster_GuiChai_White_w",
    },
    remnantClasses = {
      ["/PBZCombatAsset/ActorData/Mobs/039_GuiChai_White/BP_Monster_GuiChai_White.BP_Monster_GuiChai_White_C"] = "白衣鬼差",
    },
    trainerRegions = {
      ["BP_Monster_GuiChai_White_C"] = "PangZhen",
    },
    hpBase = 1700,
    variantHp = {
      ["BP_Monster_GuiChai_White_PangZhenBoss_C"] = 3000.0,
    },
    qiBase = 1100.0,
    variantQi = {
      ["BP_Monster_GuiChai_White_Base_C"] = 0,
      ["BP_Monster_GuiChai_White_PangZhenBoss_C"] = 1200.0,
    },
    pressureBase = 100.0,
    variantPressure = {
      ["BP_Monster_GuiChai_White_Base_C"] = 0,
    },
    attackBase = 100.0,
    variantAttack = {
      ["BP_Monster_GuiChai_White_Base_C"] = 0,
    },
    inflictionBase = 1000.0,
    variantInfliction = {
      ["BP_Monster_GuiChai_White_Base_C"] = 0,
    },
    displayAsset = "/HuaShira/Characters/Monster/GuiChai_White/SkinParts/GuiChaiWhite_Body.GuiChaiWhite_Body",
    idlePose = "/HuaShira/Characters/Monster/GuiChai_White/Anim/GuiChai_White_Battle_Idle.GuiChai_White_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r_Socket", asset="/HuaShira/Weapon/Monster/GuiChai/GuiChai_White_Blade.GuiChai_White_Blade", parent="body", socket="weapon_r_Socket" },
      },
    },
    displayParts = {
      { name="CA_GuiChaiWhite_Cloth02", asset="/HuaShira/Characters/Monster/GuiChai_White/SkinParts/CA_GuiChaiWhite_Cloth02.CA_GuiChaiWhite_Cloth02", parent="body", cloth=true },
      { name="CA_GuiChaiWhite_Cloth01", asset="/HuaShira/Characters/Monster/GuiChai_White/SkinParts/CA_GuiChaiWhite_Cloth01.CA_GuiChaiWhite_Cloth01", parent="body", cloth=true },
    },
    moves = {
      { name = "NOMAL-刀，冲锋砍", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 0.77, impactSeconds = 0.271, pose = {asset="/HuaShira/Characters/Monster/GuiChai_White/Anim/GuiChai_White_SpecialAttack_13.GuiChai_White_SpecialAttack_13", start=1.260, impact=1.531, finish=1.791}, shieldImpact = "contact", hitWindows = {0.2709,0.3709,0.4421,0.5421,1.2432,1.3432} },
      { name = "刀，快速斜砍", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 2.13, impactSeconds = 0.398, pose = {asset="/HuaShira/Characters/Monster/GuiChai_White/Anim/GuiChai_White_MiddleAttack_02.GuiChai_White_MiddleAttack_02", start=0.118, impact=0.398, finish=0.658}, shieldImpact = "contact", hitWindows = {0.3985,0.5485} },
      { name = "刀，左闪砍两刀", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 2.43, impactSeconds = 0.467, pose = {asset="/HuaShira/Characters/Monster/GuiChai_White/Anim/GuiChai_White_SpecialAttack_08.GuiChai_White_SpecialAttack_08", start=0.187, impact=0.467, finish=0.727}, shieldImpact = "contact", hitWindows = {0.4669,0.6169,0.7766,0.9266} },
      { name = "刀，转身斜砍", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 3.03, impactSeconds = 1.012, pose = {asset="/HuaShira/Characters/Monster/GuiChai_White/Anim/GuiChai_White_HeavyAttack_02.GuiChai_White_HeavyAttack_02", start=0.732, impact=1.012, finish=1.272}, shieldImpact = "contact", hitWindows = {1.0122,1.1622} },
    },
  },
  ["041_Bandit"] = {
    name = "山贼高手 / 狂焰山贼 / 马匪 / 山贼",
    actors = { "BP_Monster_Bandit_Sword_C", "BP_Monster_Bandit_Sword_Fire_C", "BP_Monster_Bandit_Sword_Rider_C", "BP_Monster_Bandit_Sword_ShieldBroken_C" },
    shields = {
      ["BP_Monster_Bandit_Sword_C"] = {asset="/HuaShira/Characters/Monster/Bandits/Anim/Bandits_DefenceNormal_A.Bandits_DefenceNormal_A", start=0, counter=0, durability=0.45, passiveClass="GA_Bandit_MonsterShield_Passive_C", shieldAsset="/HuaShira/Weapon/Monster/Bandits/Bandits_Shield.Bandits_Shield"},
    },
    drawnShields = {
      ["BP_Monster_Bandit_Sword_Rider_C"] = {asset="/HuaShira/Characters/Monster/Bandits/Anim/Bandits_DefenceNormal_A.Bandits_DefenceNormal_A", start=0, counter=0, durability=0.3, passiveClass="GA_BanditRider_MonsterShield_Passive_C", shieldAsset="/HuaShira/Weapon/Monster/Bandits/Bandits_Shield.Bandits_Shield", heldAsset="/HuaShira/Weapon/Monster/Bandits/Bandits_Shield.Bandits_Shield", heldSocket="weapon_l"},
    },
    capsules = {
      ["BP_Monster_Bandit_Sword_C"] = {radius=50, height=100},
      ["BP_Monster_Bandit_Sword_Fire_C"] = {radius=52.5, height=105},
      ["BP_Monster_Bandit_Sword_Rider_C"] = {radius=50, height=100},
      ["BP_Monster_Bandit_Sword_ShieldBroken_C"] = {radius=50, height=100},
    },
    armorWear = {
      ["BP_Monster_Bandit_Sword_C"] = {contact=0.3},
      ["BP_Monster_Bandit_Sword_Fire_C"] = {contact=0.3},
      ["BP_Monster_Bandit_Sword_Rider_C"] = {contact=0.3, projectile=0.2},
      ["BP_Monster_Bandit_Sword_ShieldBroken_C"] = {contact=0.3},
    },
    poisonResistances = {
      ["BP_Monster_Bandit_Sword_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_Bandit_Sword_Fire_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_Bandit_Sword_Rider_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_Bandit_Sword_ShieldBroken_C"] = {damage=-0.16, buildup=-0.16},
    },
    codexNames = {
      ["BP_Monster_Bandit_Sword_C"] = "山贼高手",
      ["BP_Monster_Bandit_Sword_Fire_C"] = "狂焰山贼",
      ["BP_Monster_Bandit_Sword_Rider_C"] = "马匪",
      ["BP_Monster_Bandit_Sword_ShieldBroken_C"] = "山贼",
    },
    codexIcons = {
      ["BP_Monster_Bandit_Sword_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_Bandit_Sword_w.T_BP_Monster_Bandit_Sword_w",
      ["BP_Monster_Bandit_Sword_Fire_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_Bandit_Sword_Fire_w.T_BP_Monster_Bandit_Sword_Fire_w",
      ["BP_Monster_Bandit_Sword_Rider_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_Bandit_Sword_Horse_w.T_BP_Monster_Bandit_Sword_Horse_w",
      ["BP_Monster_Bandit_Sword_ShieldBroken_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_Bandit_Sword_ShieldBroken_w.T_BP_Monster_Bandit_Sword_ShieldBroken_w",
    },
    remnantClasses = {
      ["/PBZCombatAsset/ActorData/Mobs/041_Bandit/BP_Monster_Bandit_Sword.BP_Monster_Bandit_Sword_C"] = "山贼高手",
      ["/PBZCombatAsset/ActorData/Mobs/041_Bandit/BP_Monster_Bandit_Sword_Fire.BP_Monster_Bandit_Sword_Fire_C"] = "狂焰山贼",
      ["/PBZCombatAsset/ActorData/Mobs/041_Bandit/BP_Monster_Bandit_Sword_Rider.BP_Monster_Bandit_Sword_Rider_C"] = "马匪",
      ["/PBZCombatAsset/ActorData/Mobs/041_Bandit/BP_Monster_Bandit_Sword_ShieldBroken.BP_Monster_Bandit_Sword_ShieldBroken_C"] = "山贼",
    },
    trainerRegions = {
      ["BP_Monster_Bandit_Sword_C"] = "FuJiZhiLin",
      ["BP_Monster_Bandit_Sword_Fire_C"] = "FuJiZhiLin",
      ["BP_Monster_Bandit_Sword_Rider_C"] = "FuJiZhiLin",
      ["BP_Monster_Bandit_Sword_ShieldBroken_C"] = "FuJiZhiLin",
    },
    hpBase = 1100,
    variantHp = {
      ["BP_Monster_Bandit_Sword_Rider_C"] = 1700.0,
    },
    qiBase = 800.0,
    variantQi = {
      ["BP_Monster_Bandit_Sword_Rider_C"] = 1100.0,
    },
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 1000.0,
    displayAsset = "/HuaShira/Characters/Monster/Bandits/Bandits.Bandits",
    idlePose = "/HuaShira/Characters/Monster/Bandits/Anim/Bandits_Battle_Idle.Bandits_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r_Socket", asset="/HuaShira/Weapon/Monster/Bandits/Bandits_Knife.Bandits_Knife", parent="body", socket="weapon_r_Socket" },
        { name="weapon_l", asset="/HuaShira/Weapon/Monster/Bandits/Bandits_Shield.Bandits_Shield", parent="body", socket="weapon_l" },
        { name="Pt_Bow_Back_Socket", asset="/HuaShira/Weapon/Monster/Bandits/Bandits_Bow.Bandits_Bow", parent="body", socket="Pt_Bow_Back_Socket" },
      },
      {
        { name="weapon_r", asset="/HuaShira/Weapon/Monster/Bandits/Bandits_Knife.Bandits_Knife", parent="body", socket="weapon_r" },
      },
      {
        { name="Weapon_r_socket", asset="/HuaShira/Weapon/Monster/Bandits/Bandits_Knife.Bandits_Knife", parent="body", socket="Weapon_r_socket" },
        { name="Pt_Shield_Back", asset="/HuaShira/Weapon/Monster/Bandits/Bandits_Shield.Bandits_Shield", parent="body", socket="Pt_Shield_Back" },
        { name="Pt_Bow_Back_Socket", asset="/HuaShira/Weapon/Monster/Bandits/Bandits_Bow.Bandits_Bow", parent="body", socket="Pt_Bow_Back_Socket" },
      },
    },
    weaponSet = 1,
    variantWeaponSet = {
      ["BP_Monster_Bandit_Sword_Fire_C"] = 2,
      ["BP_Monster_Bandit_Sword_Rider_C"] = 3,
      ["BP_Monster_Bandit_Sword_ShieldBroken_C"] = 2,
    },
    variants = {
      ["BP_Monster_Bandit_Sword_Fire_C"] = {
        moves = {
          { name = "CA动作 · 短版", kind = "normal", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0, duration = 4.17, impactSeconds = 0.853, pose = {asset="/HuaShira/Characters/Monster/Bandits/Anim/Bandits_SpecialSkill_03.Bandits_SpecialSkill_03", start=5.673, impact=5.953, finish=6.213}, shieldImpact = "contact", travelCm = 11.47, hitWindows = {0.8526,0.9326} },
          { name = "二连砍", kind = "special", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0.3, duration = 3.87, impactSeconds = 0.945, pose = {asset="/HuaShira/Characters/Monster/Bandits/Anim/Bandits_SpecialAttack_04.Bandits_SpecialAttack_04", start=1.365, impact=1.645, finish=1.905}, shieldImpact = "contact", travelCm = 15.48, hitWindows = {0.9446,1.0246,1.6857,1.7657} },
          { name = "长突进重砍", kind = "special", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0.3, duration = 4.2, impactSeconds = 1.995, pose = {asset="/HuaShira/Characters/Monster/Bandits/Anim/Bandits_SpecialAttack_07.Bandits_SpecialAttack_07", start=1.715, impact=1.995, finish=2.255}, shieldImpact = "contact", travelCm = 139.45, hitWindows = {1.9949,2.1149} },
          { name = "突进砍", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 3.45, impactSeconds = 1.157, pose = {asset="/HuaShira/Characters/Monster/Bandits/Anim/Bandits_SpecialAttack_08.Bandits_SpecialAttack_08", start=1.427, impact=1.707, finish=1.967}, shieldImpact = "contact", travelCm = 14.7, hitWindows = {1.1570,1.2770} },
        },
      },
      ["BP_Monster_Bandit_Sword_Rider_C"] = {
        moves = {
          { name = "CA动作 · 短版", kind = "normal", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0, duration = 4.17, impactSeconds = 0.853, pose = {asset="/HuaShira/Characters/Monster/Bandits/Anim/Bandits_SpecialSkill_03.Bandits_SpecialSkill_03", start=5.673, impact=5.953, finish=6.213}, shieldImpact = "contact", travelCm = 11.47, hitWindows = {0.8526,0.9326} },
          { name = "二连砍", kind = "special", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0.3, duration = 3.87, impactSeconds = 0.945, pose = {asset="/HuaShira/Characters/Monster/Bandits/Anim/Bandits_SpecialAttack_04.Bandits_SpecialAttack_04", start=1.365, impact=1.645, finish=1.905}, shieldImpact = "contact", travelCm = 15.48, hitWindows = {0.9446,1.0246,1.6857,1.7657} },
          { name = "长突进重砍", kind = "special", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0.3, duration = 4.2, impactSeconds = 1.995, pose = {asset="/HuaShira/Characters/Monster/Bandits/Anim/Bandits_SpecialAttack_07.Bandits_SpecialAttack_07", start=1.715, impact=1.995, finish=2.255}, shieldImpact = "contact", travelCm = 139.45, hitWindows = {1.9949,2.1149} },
          { name = "突进砍", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 3.45, impactSeconds = 1.157, pose = {asset="/HuaShira/Characters/Monster/Bandits/Anim/Bandits_SpecialAttack_08.Bandits_SpecialAttack_08", start=1.427, impact=1.707, finish=1.967}, shieldImpact = "contact", travelCm = 14.7, hitWindows = {1.1570,1.2770} },
        },
      },
      ["BP_Monster_Bandit_Sword_ShieldBroken_C"] = {
        moves = {
          { name = "CA动作 · 短版", kind = "normal", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0, duration = 4.17, impactSeconds = 0.853, pose = {asset="/HuaShira/Characters/Monster/Bandits/Anim/Bandits_SpecialSkill_03.Bandits_SpecialSkill_03", start=5.673, impact=5.953, finish=6.213}, shieldImpact = "contact", travelCm = 11.47, hitWindows = {0.8526,0.9326} },
          { name = "二连砍", kind = "special", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0.3, duration = 3.87, impactSeconds = 0.945, pose = {asset="/HuaShira/Characters/Monster/Bandits/Anim/Bandits_SpecialAttack_04.Bandits_SpecialAttack_04", start=1.365, impact=1.645, finish=1.905}, shieldImpact = "contact", travelCm = 15.48, hitWindows = {0.9446,1.0246,1.6857,1.7657} },
          { name = "长突进重砍", kind = "special", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0.3, duration = 4.2, impactSeconds = 1.995, pose = {asset="/HuaShira/Characters/Monster/Bandits/Anim/Bandits_SpecialAttack_07.Bandits_SpecialAttack_07", start=1.715, impact=1.995, finish=2.255}, shieldImpact = "contact", travelCm = 139.45, hitWindows = {1.9949,2.1149} },
          { name = "突进砍", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 3.45, impactSeconds = 1.157, pose = {asset="/HuaShira/Characters/Monster/Bandits/Anim/Bandits_SpecialAttack_08.Bandits_SpecialAttack_08", start=1.427, impact=1.707, finish=1.967}, shieldImpact = "contact", travelCm = 14.7, hitWindows = {1.1570,1.2770} },
        },
      },
    },
    moves = {
      { name = "CA动作 · 短版", kind = "normal", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0, duration = 4.17, impactSeconds = 0.853, pose = {asset="/HuaShira/Characters/Monster/Bandits/Anim/Bandits_SpecialSkill_03.Bandits_SpecialSkill_03", start=5.673, impact=5.953, finish=6.213}, shieldImpact = "contact", travelCm = 11.47, hitWindows = {0.8526,0.9326} },
      { name = "二连砍", kind = "special", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0.3, duration = 3.87, impactSeconds = 0.945, pose = {asset="/HuaShira/Characters/Monster/Bandits/Anim/Bandits_SpecialAttack_04.Bandits_SpecialAttack_04", start=1.365, impact=1.645, finish=1.905}, shieldImpact = "contact", travelCm = 15.48, hitWindows = {0.9446,1.0246,1.6857,1.7657} },
      { name = "长突进重砍", kind = "special", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0.3, duration = 4.2, impactSeconds = 1.995, pose = {asset="/HuaShira/Characters/Monster/Bandits/Anim/Bandits_SpecialAttack_07.Bandits_SpecialAttack_07", start=1.715, impact=1.995, finish=2.255}, shieldImpact = "contact", travelCm = 139.45, hitWindows = {1.9949,2.1149} },
      { name = "突进砍", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 3.45, impactSeconds = 1.157, pose = {asset="/HuaShira/Characters/Monster/Bandits/Anim/Bandits_SpecialAttack_08.Bandits_SpecialAttack_08", start=1.427, impact=1.707, finish=1.967}, shieldImpact = "contact", travelCm = 14.7, hitWindows = {1.1570,1.2770} },
    },
  },
  ["042_AHua"] = {
    name = "新娘阿花",
    actors = { "BP_Monster_AHua_Base_C", "BP_Monster_AHua_GuiTouDao_C" },
    armorWear = {
      ["BP_Monster_AHua_GuiTouDao_C"] = {contact=3},
    },
    bloodResistances = {
      ["BP_Monster_AHua_GuiTouDao_C"] = {small=1, burst=1, nonMeat=true},
    },
    frostResistances = {
      ["BP_Monster_AHua_GuiTouDao_C"] = {ice=0.3, duration=0.3},
    },
    lightningResistances = {
      ["BP_Monster_AHua_GuiTouDao_C"] = {damage=-0.16},
    },
    poisonResistances = {
      ["BP_Monster_AHua_GuiTouDao_C"] = {damage=1, buildup=1},
    },
    codexIcons = {
      ["BP_Monster_AHua_GuiTouDao_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_AHua_GuiTouDao_w.T_BP_Monster_AHua_GuiTouDao_w",
    },
    hpBase = 9000,
    qiBase = 2000.0,
    variantQi = {
      ["BP_Monster_AHua_Base_C"] = 0,
    },
    pressureBase = 100.0,
    variantPressure = {
      ["BP_Monster_AHua_Base_C"] = 0,
    },
    attackBase = 100.0,
    variantAttack = {
      ["BP_Monster_AHua_Base_C"] = 0,
    },
    inflictionBase = 1200.0,
    variantInfliction = {
      ["BP_Monster_AHua_Base_C"] = 0,
    },
    displayAsset = "/HuaShira/Characters/EliteMonster/AHua/SkinParts/AHua_Body.AHua_Body",
    idlePose = "/HuaShira/Characters/EliteMonster/AHua/Anim/K/AHua_Battle_Idle.AHua_Battle_Idle",
    displayParts = {
      { name="CA_AHua_Cloth01", asset="/HuaShira/Characters/EliteMonster/AHua/SkinParts/CA_AHua_Cloth01.CA_AHua_Cloth01", parent="body", cloth=true },
      { name="CA_AHua_Cloth02", asset="/HuaShira/Characters/EliteMonster/AHua/SkinParts/CA_AHua_Cloth02.CA_AHua_Cloth02", parent="body", cloth=true },
      { name="CA_AHua_Cloth03", asset="/HuaShira/Characters/EliteMonster/AHua/SkinParts/CA_AHua_Cloth03.CA_AHua_Cloth03", parent="body", cloth=true },
      { name="weapon_r_Socket", asset="/HuaShira/Weapon/Monster/AHua/AHua_Weapon.AHua_Weapon", parent="body", socket="weapon_r_Socket" },
    },
    moves = {
      { name = "聚拢花", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 3.55, impactSeconds = 1.314, pose = {asset="/HuaShira/Characters/EliteMonster/AHua/Anim/K/AHua_SpecialAttack_05_BanBen2.AHua_SpecialAttack_05_BanBen2", start=1.034, impact=1.314, finish=1.574}, shieldImpact = "contact", weaponBonus = "twoHandedWeaponDamage", hitWindows = {1.3139,1.4188} },
      { name = "后撤聚拢花", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 2.97, impactSeconds = 0.785, pose = {asset="/HuaShira/Characters/EliteMonster/AHua/Anim/K/AHua_SpecialAttack_09.AHua_SpecialAttack_09", start=0.505, impact=0.785, finish=1.045}, shieldImpact = "contact", weaponBonus = "twoHandedWeaponDamage", hitWindows = {0.7849,1.0851}, flower = {aimAt=0.931, delay=8, cooldown=20, bladeMissDistance=290, petals=6, orbitRadius=2500, orbitSpeed=0.05, petalHeight=100, petalRadius=100, interval=2, petalMult=1, radius=800, mult=1.5} },
      { name = "特殊 · 07", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 3.97, impactSeconds = 1.009, pose = {asset="/HuaShira/Characters/EliteMonster/AHua/Anim/K/AHua_SpecialAttack_07.AHua_SpecialAttack_07", start=1.659, impact=1.939, finish=2.199}, shieldImpact = "contact", weaponBonus = "twoHandedWeaponDamage", hitWindows = {1.0088,1.1037} },
      { name = "特殊 · 03", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 4.35, impactSeconds = 1.356, pose = {asset="/HuaShira/Characters/EliteMonster/AHua/Anim/K/AHua_SpecialAttack_08.AHua_SpecialAttack_08", start=1.076, impact=1.356, finish=1.616}, shieldImpact = "contact", weaponBonus = "twoHandedWeaponDamage", hitWindows = {1.3557,1.5057} },
    },
  },
  ["043_Scavenger"] = {
    name = "活人偶清道夫",
    actors = { "BP_Monster_Scavenger_C", "BP_Monster_Scavenger_LengTu_C" },
    capsules = {
      ["BP_Monster_Scavenger_C"] = {radius=200, height=500},
      ["BP_Monster_Scavenger_LengTu_C"] = {radius=200, height=500},
    },
    armorWear = {
      ["BP_Monster_Scavenger_C"] = {contact=3},
      ["BP_Monster_Scavenger_LengTu_C"] = {contact=3},
    },
    bloodResistances = {
      ["BP_Monster_Scavenger_C"] = {small=-0.16, burst=0.3},
      ["BP_Monster_Scavenger_LengTu_C"] = {small=-0.16, burst=0.3},
    },
    poisonResistances = {
      ["BP_Monster_Scavenger_C"] = {damage=0.6, buildup=0.6},
      ["BP_Monster_Scavenger_LengTu_C"] = {damage=0.6, buildup=0.6},
    },
    codexIcons = {
      ["BP_Monster_Scavenger_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_Scavenger_w.T_BP_Monster_Scavenger_w",
    },
    hpBase = 10000,
    variantHp = {
      ["BP_Monster_Scavenger_LengTu_C"] = 6000.0,
    },
    qiBase = 4000.0,
    variantQi = {
      ["BP_Monster_Scavenger_LengTu_C"] = 1600.0,
    },
    pressureBase = 150.0,
    variantPressure = {
      ["BP_Monster_Scavenger_LengTu_C"] = 100.0,
    },
    attackBase = 150.0,
    variantAttack = {
      ["BP_Monster_Scavenger_LengTu_C"] = 100.0,
    },
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/EliteMonster/Scavenger/SkinPart/Scavenger_Body.Scavenger_Body",
    idlePose = "/HuaShira/Characters/EliteMonster/Scavenger/Anim/Scavenger_Battle_Idle.Scavenger_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r", asset="/HuaShira/Characters/EliteMonster/Scavenger/Weapon/Scavenger_Sword.Scavenger_Sword", parent="body", socket="weapon_r" },
      },
    },
    displayParts = {
      { name="Spear", asset="/HuaShira/Weapon/Monster/Scavenger/Scavenger_Spear.Scavenger_Spear", parent="body", socket="SpearHoldPoint" },
      { name="CA_Scavenger_Head", asset="/HuaShira/Characters/EliteMonster/Scavenger/SkinPart/CA_Scavenger_Head.CA_Scavenger_Head", parent="body", cloth=true },
      { name="CA_Scavenger_Robe", asset="/HuaShira/Characters/EliteMonster/Scavenger/SkinPart/CA_Scavenger_Robe.CA_Scavenger_Robe", parent="body", cloth=true },
      { name="CA_Scavenger_Sleeve", asset="/HuaShira/Characters/EliteMonster/Scavenger/SkinPart/CA_Scavenger_Sleeve.CA_Scavenger_Sleeve", parent="body", cloth=true },
    },
    moves = {
      { name = "特殊攻击 · 01", kind = "normal", mult = 1.5, pressure = 1.5, weight = 100, costShare = 0, duration = 6.83, impactSeconds = 1.288, pose = {asset="/HuaShira/Characters/EliteMonster/Scavenger/Anim/Scavenger_SpecialAttack_06.Scavenger_SpecialAttack_06", start=1.008, impact=1.288, finish=1.548}, shieldImpact = "contact", hitWindows = {1.2876,1.4876,2.4428,2.6428,4.6697,4.8697} },
      { name = "技能 · 05", kind = "special", mult = 2.0, pressure = 2, weight = 100, costShare = 0.5, duration = 7.9, impactSeconds = 1.966, pose = {asset="/HuaShira/Characters/EliteMonster/Scavenger/Anim/Scavenger_SpecialAttack_05.Scavenger_SpecialAttack_05", start=1.686, impact=1.966, finish=2.226}, hitWindows = {1.9659,1.9992} },
      { name = "特殊攻击 · 03", kind = "special", mult = 1.5, pressure = 1.5, weight = 100, costShare = 0.5, duration = 4.33, impactSeconds = 1.204, pose = {asset="/HuaShira/Characters/EliteMonster/Scavenger/Anim/Scavenger_Skill_16.Scavenger_Skill_16", start=0.924, impact=1.204, finish=1.464}, hitWindows = {1.2041,1.2374} },
      { name = "技能 · 12", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 4.22, impactSeconds = 1.699, pose = {asset="/HuaShira/Characters/EliteMonster/Scavenger/Anim/Scavenger_SpecialSkill_10.Scavenger_SpecialSkill_10", start=1.419, impact=1.699, finish=1.959}, shieldImpact = "contact", hitWindows = {1.6991,1.7991} },
    },
  },
  ["044_PengMeng"] = {
    name = "斧老大：彭猛",
    actors = { "BP_Monster_PengMeng_Axe_C", "BP_Monster_PengMeng_Axe_NPC_C", "BP_Monster_PengMeng_Base_C" },
    capsules = {
      ["BP_Monster_PengMeng_Axe_C"] = {radius=91.8363, height=240},
      ["BP_Monster_PengMeng_Axe_NPC_C"] = {radius=91.8363, height=240},
    },
    armorWear = {
      ["BP_Monster_PengMeng_Axe_C"] = {contact=7},
      ["BP_Monster_PengMeng_Axe_NPC_C"] = {contact=7},
    },
    bloodResistances = {
      ["BP_Monster_PengMeng_Axe_C"] = {small=-0.3},
      ["BP_Monster_PengMeng_Axe_NPC_C"] = {small=-0.3},
    },
    frostResistances = {
      ["BP_Monster_PengMeng_Axe_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_PengMeng_Axe_NPC_C"] = {ice=0.3, duration=0.3},
    },
    lightningResistances = {
      ["BP_Monster_PengMeng_Axe_C"] = {damage=0.3},
      ["BP_Monster_PengMeng_Axe_NPC_C"] = {damage=0.3},
    },
    poisonResistances = {
      ["BP_Monster_PengMeng_Axe_C"] = {damage=-0.3, buildup=-0.3},
      ["BP_Monster_PengMeng_Axe_NPC_C"] = {damage=-0.3, buildup=-0.3},
    },
    codexIcons = {
      ["BP_Monster_PengMeng_Axe_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_PengMeng_Axe_w.T_BP_Monster_PengMeng_Axe_w",
    },
    hpBase = 8000,
    qiBase = 4000.0,
    variantQi = {
      ["BP_Monster_PengMeng_Base_C"] = 0,
    },
    pressureBase = 120.0,
    variantPressure = {
      ["BP_Monster_PengMeng_Base_C"] = 0,
    },
    attackBase = 120.0,
    variantAttack = {
      ["BP_Monster_PengMeng_Base_C"] = 0,
    },
    inflictionBase = 1200.0,
    variantInfliction = {
      ["BP_Monster_PengMeng_Base_C"] = 0,
    },
    displayAsset = "/HuaShira/Characters/Boss/PengMeng/SkinParts/PengMeng_Body.PengMeng_Body",
    idlePose = "/HuaShira/Characters/Boss/PengMeng/Anim/PengMeng_Battle_Idle.PengMeng_Battle_Idle",
    displayParts = {
      { name="CA_PengMeng_Cloth01", asset="/HuaShira/Characters/Boss/PengMeng/SkinParts/CA_PengMeng_Cloth01.CA_PengMeng_Cloth01", parent="body", cloth=true },
      { name="weapon_r_Socket", asset="/HuaShira/Weapon/Monster/PengMeng/PengMeng_Weapon.PengMeng_Weapon", parent="body", socket="weapon_r_Socket" },
    },
    moves = {
      { name = "前走踩地-中", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 3.9, impactSeconds = 1.244, pose = {asset="/HuaShira/Characters/Boss/PengMeng/Anim/PengMeng_SpecialAttack_06.PengMeng_SpecialAttack_06", start=0.964, impact=1.244, finish=1.504}, shieldImpact = "contact", hitWindows = {1.2441,1.3489} },
      { name = "重下劈", kind = "special", mult = 2.0, pressure = 1, weight = 100, costShare = 0.5, duration = 5.67, impactSeconds = 1.515, pose = {asset="/HuaShira/Characters/Boss/PengMeng/Anim/PengMeng_SpecialAttack_09.PengMeng_SpecialAttack_09", start=1.235, impact=1.515, finish=1.775}, shieldImpact = "contact", hitWindows = {1.5149,1.6649} },
      { name = "转身大旋风-中远", kind = "special", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0.5, duration = 5.77, impactSeconds = 2.551, pose = {asset="/HuaShira/Characters/Boss/PengMeng/Anim/PengMeng_SpecialAttack_11.PengMeng_SpecialAttack_11", start=2.271, impact=2.551, finish=2.811}, shieldImpact = "contact", hitWindows = {2.5508,2.6615} },
      { name = "右踩接右挥", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.5, duration = 6.57, impactSeconds = 2.293, pose = {asset="/HuaShira/Characters/Boss/PengMeng/Anim/PengMeng_SpecialAttack_08.PengMeng_SpecialAttack_08", start=1.184, impact=2.526, finish=2.786}, shieldImpact = "contact", hitWindows = {1.3289,1.4175,2.2930,2.4430} },
    },
  },
  ["045_JingYe"] = {
    name = "亡命徒：荆野",
    actors = { "BP_Monster_Horse_JingYe_C", "BP_Monster_JingYe_C", "BP_Monster_JingYe_HumanoidTest_C" },
    drawnShields = {
      ["BP_Monster_JingYe_C"] = {asset="/HuaShira/Characters/EliteMonster/JingYe/Anim/Stance/JingYe_DefenceNormal_C.JingYe_DefenceNormal_C", start=0, counter=0.25, durability=0.15, passiveClass="GA_MonsterShield_Passive_JingYe_C", shieldAsset="/HuaShira/Characters/EliteMonster/JingYe/Weapon/JingYe_Shield.JingYe_Shield", heldAsset="/HuaShira/Characters/EliteMonster/JingYe/Weapon/JingYe_Shield.JingYe_Shield", heldSocket="weapon_l_socket"},
    },
    capsules = {
      ["BP_Monster_Horse_JingYe_C"] = {radius=42, height=90},
      ["BP_Monster_JingYe_C"] = {radius=55, height=130},
      ["BP_Monster_JingYe_HumanoidTest_C"] = {radius=55, height=130},
    },
    bloodResistances = {
      ["BP_Monster_Horse_JingYe_C"] = {small=-0.16, burst=-0.16},
      ["BP_Monster_JingYe_C"] = {small=0.6, burst=0.3},
      ["BP_Monster_JingYe_HumanoidTest_C"] = {small=0.6, burst=0.3},
    },
    frostResistances = {
      ["BP_Monster_Horse_JingYe_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_JingYe_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_JingYe_HumanoidTest_C"] = {ice=-0.16, duration=-0.16},
    },
    lightningResistances = {
      ["BP_Monster_Horse_JingYe_C"] = {damage=0.3},
      ["BP_Monster_JingYe_C"] = {damage=-0.16},
      ["BP_Monster_JingYe_HumanoidTest_C"] = {damage=-0.16},
    },
    poisonResistances = {
      ["BP_Monster_Horse_JingYe_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_JingYe_C"] = {damage=0.6, buildup=0.6},
      ["BP_Monster_JingYe_HumanoidTest_C"] = {damage=0.6, buildup=0.6},
    },
    codexIcons = {
      ["BP_Monster_JingYe_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_JingYe_w.T_BP_Monster_JingYe_w",
    },
    hpBase = 12000,
    variantHp = {
      ["BP_Monster_Horse_JingYe_C"] = 1800.0,
      ["BP_Monster_JingYe_HumanoidTest_C"] = 5800.0,
    },
    qiBase = 2000.0,
    variantQi = {
      ["BP_Monster_Horse_JingYe_C"] = 0,
      ["BP_Monster_JingYe_HumanoidTest_C"] = 1700.0,
    },
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/EliteMonster/JingYe/SkinParts/JingYe_Body.JingYe_Body",
    idlePose = "/HuaShira/Characters/EliteMonster/JingYe/Anim/JingYe_Battle_Idle.JingYe_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r_socket", asset="/HuaShira/Characters/EliteMonster/JingYe/Weapon/JingYe_Weapon.JingYe_Weapon", parent="body", socket="weapon_r_socket" },
        { name="spine_05_socket", asset="/HuaShira/Characters/EliteMonster/JingYe/Weapon/JingYe_Shield.JingYe_Shield", parent="body", socket="spine_05_socket" },
        { name="beltHead", asset="/HuaShira/Characters/EliteMonster/JingYe/JingYe_DeadHead.JingYe_DeadHead", parent="body", socket="beltHead" },
      },
      {
      },
      {
        { name="weapon_r_socket", asset="/HuaShira/Characters/EliteMonster/JingYe/Weapon/JingYe_Weapon.JingYe_Weapon", parent="body", socket="weapon_r_socket" },
        { name="beltHead", asset="/HuaShira/Characters/EliteMonster/JingYe/JingYe_DeadHead.JingYe_DeadHead", parent="body", socket="beltHead" },
        { name="weapon_l_socket", asset="/HuaShira/Characters/EliteMonster/JingYe/Weapon/JingYe_Shield.JingYe_Shield", parent="body", socket="weapon_l_socket" },
      },
    },
    weaponSet = 1,
    variantWeaponSet = {
      ["BP_Monster_Horse_JingYe_C"] = 2,
      ["BP_Monster_JingYe_HumanoidTest_C"] = 3,
    },
    displayParts = {
      { name="meshhead", asset="/HuaShira/Characters/EliteMonster/JingYe/SkinParts/JingYe_Head.JingYe_Head", parent="body" },
    },
    moves = {
      { name = "86血蓝眼", kind = "normal", mult = 1.5, pressure = 1.5, weight = 100, costShare = 0, duration = 3.93, impactSeconds = 1.585, pose = {asset="/HuaShira/Characters/EliteMonster/JingYe/Horse_Anim/JingYe_Horse_Skill_52_man.JingYe_Horse_Skill_52_man", start=1.305, impact=1.585, finish=1.845}, shieldImpact = "contact", hitWindows = {1.5846,1.7617} },
      { name = "88飞天蓝眼大草", kind = "special", mult = 1.5, pressure = 1.5, weight = 100, costShare = 0.5, duration = 3.93, impactSeconds = 1.584, pose = {asset="/HuaShira/Characters/EliteMonster/JingYe/Horse_Anim/JingYe_Horse_Skill_51_01_man.JingYe_Horse_Skill_51_01_man", start=1.304, impact=1.584, finish=1.844}, shieldImpact = "contact", hitWindows = {1.5838,1.7433} },
      { name = "转身重下劈", kind = "special", mult = 1.2, pressure = 1, weight = 100, costShare = 0.4, duration = 3.28, impactSeconds = 1.227, pose = {asset="/HuaShira/Characters/EliteMonster/JingYe/Anim/JingYe_SpecialSkill_02_B.JingYe_SpecialSkill_02_B", start=0.947, impact=1.227, finish=1.487}, shieldImpact = "contact", hitWindows = {1.2267,1.3371} },
      { name = "36中距离右侧追击", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 2.35, impactSeconds = 0.658, pose = {asset="/HuaShira/Characters/EliteMonster/JingYe/Horse_Anim/JingYe_Horse_Skill_36_man.JingYe_Horse_Skill_36_man", start=1.228, impact=1.508, finish=1.768}, shieldImpact = "contact", hitWindows = {0.6582,0.8471} },
    },
  },
  ["046_Yuu"] = {
    name = "少主护卫：玉妖",
    actors = { "BP_Monster_Yuu_C" },
    capsules = {
      ["BP_Monster_Yuu_C"] = {radius=50, height=103},
    },
    armorWear = {
      ["BP_Monster_Yuu_C"] = {contact=0.3},
    },
    bloodResistances = {
      ["BP_Monster_Yuu_C"] = {small=0.3},
    },
    frostResistances = {
      ["BP_Monster_Yuu_C"] = {ice=-0.16, duration=-0.16},
    },
    lightningResistances = {
      ["BP_Monster_Yuu_C"] = {damage=-0.3},
    },
    codexIcons = {
      ["BP_Monster_Yuu_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_Yuu_w.T_BP_Monster_Yuu_w",
    },
    hpBase = 8000,
    qiBase = 1200.0,
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/EliteBoss/Yuu/SkinParts/Yuu_Body.Yuu_Body",
    idlePose = "/HuaShira/Characters/EliteBoss/Yuu/Anim/Locomotion/Yuu_Battle_Idle.Yuu_Battle_Idle",
    displayParts = {
      { name="meshhead", asset="/HuaShira/Characters/EliteBoss/Yuu/SkinParts/Yuu_Head.Yuu_Head", parent="body" },
      { name="CA_Yuu_Cloth02", asset="/HuaShira/Characters/EliteBoss/Yuu/SkinParts/CA_Yuu_Cloth02.CA_Yuu_Cloth02", parent="body", cloth=true },
      { name="CA_Yuu_Hair01", asset="/HuaShira/Characters/EliteBoss/Yuu/SkinParts/CA_Yuu_Hair01.CA_Yuu_Hair01", parent="body", cloth=true },
      { name="CA_Yuu_Cloth01", asset="/HuaShira/Characters/EliteBoss/Yuu/SkinParts/CA_Yuu_Cloth01.CA_Yuu_Cloth01", parent="body", cloth=true },
    },
    moves = {
      { name = "原地起跳飞踢", kind = "normal", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0, duration = 2.7, impactSeconds = 0.831, pose = {asset="/HuaShira/Characters/EliteBoss/Yuu/Anim/Yuu_SpecialAttack_01.Yuu_SpecialAttack_01", start=0.851, impact=1.131, finish=1.391}, shieldImpact = "contact", hitWindows = {0.8309,0.9227} },
      { name = "飞箭+后撤", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 3.5, impactSeconds = 0.925, pose = {asset="/HuaShira/Characters/EliteBoss/Yuu/Anim/Yuu_SpecialAttack_03.Yuu_SpecialAttack_03", start=0.645, impact=0.925, finish=1.185}, shieldImpact = "contact", hitWindows = {0.9245,1.0371,1.6848,1.7329} },
      { name = "前跳中段二连", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 4.23, impactSeconds = 0.893, pose = {asset="/HuaShira/Characters/EliteBoss/Yuu/Anim/Yuu_SpecialAttack_04.Yuu_SpecialAttack_04", start=0.613, impact=0.893, finish=1.153}, shieldImpact = "contact", hitWindows = {0.8935,1.0061,1.8207,1.8949} },
      { name = "搅棍下劈", kind = "special", mult = 0.6, pressure = 0.6, weight = 100, costShare = 0.2, duration = 2.64, impactSeconds = 0.666, pose = {asset="/HuaShira/Characters/EliteBoss/Yuu/Anim/Yuu_SpecialAttack_09.Yuu_SpecialAttack_09", start=0.424, impact=0.732, finish=1.018}, shieldImpact = "contact", hitWindows = {0.6657,0.7541,0.8367,0.9441,0.9574,1.0458,1.0929,1.2003,1.5318,1.6185} },
    },
  },
  ["047_LeiDang"] = {
    name = "组织高手：雷当",
    actors = { "BP_Monster_LeiDang_C" },
    capsules = {
      ["BP_Monster_LeiDang_C"] = {radius=58, height=120},
    },
    armorWear = {
      ["BP_Monster_LeiDang_C"] = {contact=3},
    },
    bloodResistances = {
      ["BP_Monster_LeiDang_C"] = {small=0.6, burst=0.6},
    },
    frostResistances = {
      ["BP_Monster_LeiDang_C"] = {ice=-0.16, duration=-0.16},
    },
    lightningResistances = {
      ["BP_Monster_LeiDang_C"] = {damage=-0.16},
    },
    codexIcons = {
      ["BP_Monster_LeiDang_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_LeiDang_w.T_BP_Monster_LeiDang_w",
    },
    hpBase = 9000,
    qiBase = 2400.0,
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/EliteBoss/LeiDang/SkinParts/LeiDang/LeiDang_Body.LeiDang_Body",
    appearance = { offset={ X=0, Y=0, Z=-1 }, scale={ X=1.2, Y=1.2, Z=1.2 } },
    idlePose = "/HuaShira/Characters/EliteBoss/LeiDang/Anim/LeiDang_Battle_Idle.LeiDang_Battle_Idle",
    displayParts = {
      { name="CA_LeiDang_Cloth03", asset="/HuaShira/Characters/EliteBoss/LeiDang/SkinParts/LeiDang/CA_LeiDang_Cloth03.CA_LeiDang_Cloth03", parent="body", cloth=true },
      { name="CA_LeiDang_Cloth01", asset="/HuaShira/Characters/EliteBoss/LeiDang/SkinParts/LeiDang/CA_LeiDang_Cloth01.CA_LeiDang_Cloth01", parent="body", cloth=true },
      { name="meshhair", asset="/HuaShira/Characters/EliteBoss/LeiDang/SkinParts/LeiDang_P2/LeiDang_P2_Hair01.LeiDang_P2_Hair01", parent="body" },
      { name="meshhead", asset="/HuaShira/Characters/EliteBoss/LeiDang/SkinParts/LeiDang/LeiDang_Head.LeiDang_Head", parent="body" },
      { name="meshweapon", asset="/HuaShira/Characters/EliteBoss/LeiDang/SkinParts/LeiDang/LeiDang_Weapon.LeiDang_Weapon", parent="body" },
      { name="CA_LeiDang_Cloth02", asset="/HuaShira/Characters/EliteBoss/LeiDang/SkinParts/LeiDang/CA_LeiDang_Cloth02.CA_LeiDang_Cloth02", parent="body", cloth=true },
    },
    moves = {
      { name = "正手虎炮重拳", kind = "normal", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0, duration = 3.57, impactSeconds = 1.35, pose = {asset="/HuaShira/Characters/EliteBoss/LeiDang/Anim/LeiDang_HeavyAttack_01.LeiDang_HeavyAttack_01", start=1.170, impact=1.450, finish=1.710}, shieldImpact = "contact" },
      { name = "特殊攻击 · 07", kind = "special", mult = 1.0, pressure = 1.5, weight = 100, costShare = 0.4, duration = 2.5, impactSeconds = 0.802, pose = {asset="/HuaShira/Characters/EliteBoss/LeiDang/Anim/LeiDang_SpecialAttack_09.LeiDang_SpecialAttack_09", start=0.722, impact=1.002, finish=1.262}, shieldImpact = "contact" },
      { name = "虎炮上勾拳", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.5, duration = 3.27, impactSeconds = 0.673, pose = {asset="/HuaShira/Characters/EliteBoss/LeiDang/Anim/LeiDang_MiddleAttack_02.LeiDang_MiddleAttack_02", start=0.693, impact=0.973, finish=1.233}, shieldImpact = "contact" },
      { name = "特殊攻击 · 06", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.5, duration = 3.83, impactSeconds = 1.009, pose = {asset="/HuaShira/Characters/EliteBoss/LeiDang/Anim/LeiDang_SpecialSkill_05.LeiDang_SpecialSkill_05", start=1.229, impact=1.509, finish=1.769}, shieldImpact = "contact" },
    },
  },
  ["048_HookMan"] = {
    name = "猎杀者：追命（序章版）",
    actors = { "BP_Monster_HookMan_C", "BP_Monster_HookMan_Base_C", "BP_Monster_HookMan_HorseCartCombat_C" },
    capsules = {
      ["BP_Monster_HookMan_C"] = {radius=88, height=143},
      ["BP_Monster_HookMan_HorseCartCombat_C"] = {radius=75, height=130},
    },
    armorWear = {
      ["BP_Monster_HookMan_C"] = {contact=0.3},
      ["BP_Monster_HookMan_HorseCartCombat_C"] = {contact=0.3},
    },
    bloodResistances = {
      ["BP_Monster_HookMan_C"] = {small=0.3, burst=0.6},
      ["BP_Monster_HookMan_HorseCartCombat_C"] = {small=0.3, burst=0.6},
    },
    lightningResistances = {
      ["BP_Monster_HookMan_C"] = {damage=-0.3},
      ["BP_Monster_HookMan_HorseCartCombat_C"] = {damage=-0.3},
    },
    poisonResistances = {
      ["BP_Monster_HookMan_C"] = {damage=0.3, buildup=0.3},
      ["BP_Monster_HookMan_HorseCartCombat_C"] = {damage=0.3, buildup=0.3},
    },
    codexIcons = {
      ["BP_Monster_HookMan_HorseCartCombat_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_HookMan_HorseCartCombat_w.T_BP_Monster_HookMan_HorseCartCombat_w",
    },
    hpBase = 8000,
    qiBase = 1500.0,
    variantQi = {
      ["BP_Monster_HookMan_Base_C"] = 0,
      ["BP_Monster_HookMan_C"] = 2000.0,
    },
    pressureBase = 100.0,
    variantPressure = {
      ["BP_Monster_HookMan_Base_C"] = 0,
      ["BP_Monster_HookMan_C"] = 85.0,
    },
    attackBase = 100.0,
    variantAttack = {
      ["BP_Monster_HookMan_Base_C"] = 0,
      ["BP_Monster_HookMan_C"] = 85.0,
    },
    inflictionBase = 1200.0,
    variantInfliction = {
      ["BP_Monster_HookMan_Base_C"] = 0,
    },
    displayAsset = "/HuaShira/Characters/EliteBoss/HookMan/HookMan.HookMan",
    idlePose = "/HuaShira/Characters/EliteBoss/HookMan/Anim/HookMan_Battle_Idle.HookMan_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/EliteBoss/HookMan/Weapon/HookMan_Hook_R.HookMan_Hook_R", parent="body", socket="weapon_r_Socket" },
        { name="weapon_l_Socket", asset="/HuaShira/Characters/EliteBoss/HookMan/Weapon/HookMan_Hook_L.HookMan_Hook_L", parent="body", socket="weapon_l_Socket" },
      },
    },
    moves = {
      { name = "跳起拉近蓝眼", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 4.13, impactSeconds = 0.883, pose = {asset="/HuaShira/Characters/EliteBoss/HookMan/Anim/HookMan_SpecialAttack_06_BanBen.HookMan_SpecialAttack_06_BanBen", start=0.903, impact=1.183, finish=1.443}, shieldImpact = "contact", hitWindows = {0.8834,1.0053,1.8446,1.9663} },
      { name = "前跳斩", kind = "special", mult = 0.5, pressure = 0.5, weight = 100, costShare = 0.4, duration = 2.13, impactSeconds = 0.626, pose = {asset="/HuaShira/Characters/EliteBoss/HorseCart/HookMan/HorseCart_HookMan_Skill_02.HorseCart_HookMan_Skill_02", start=0.346, impact=0.626, finish=0.886}, shieldImpact = "contact", hitWindows = {0.6262,0.7479} },
      { name = "后撤横扫", kind = "special", mult = 0.5, pressure = 0.5, weight = 100, costShare = 0.4, duration = 2.33, impactSeconds = 0.994, pose = {asset="/HuaShira/Characters/EliteBoss/HookMan/Anim/HookMan_SpecialAttack_02.HookMan_SpecialAttack_02", start=0.714, impact=0.994, finish=1.254}, shieldImpact = "contact", hitWindows = {0.9940,1.1615} },
      { name = "后撤横扫2", kind = "special", mult = 0.5, pressure = 0.5, weight = 100, costShare = 0.4, duration = 2.5, impactSeconds = 1.244, pose = {asset="/HuaShira/Characters/EliteBoss/HookMan/Anim/HookMan_SpecialAttack_03.HookMan_SpecialAttack_03", start=0.964, impact=1.244, finish=1.504}, shieldImpact = "contact", hitWindows = {1.2436,1.4279} },
    },
  },
  ["049_ChangHong"] = {
    name = "组织高手：长鸿",
    actors = { "BP_Monster_ChangHong_Base_C", "BP_Monster_ChangHong_Spear_C", "BP_Monster_ChangHong_Spear_SummonForP2_C" },
    capsules = {
      ["BP_Monster_ChangHong_Spear_C"] = {radius=60, height=120},
      ["BP_Monster_ChangHong_Spear_SummonForP2_C"] = {radius=60, height=120},
    },
    armorWear = {
      ["BP_Monster_ChangHong_Spear_C"] = {contact=3},
      ["BP_Monster_ChangHong_Spear_SummonForP2_C"] = {contact=3},
    },
    bloodResistances = {
      ["BP_Monster_ChangHong_Spear_C"] = {small=0.6, burst=0.6},
      ["BP_Monster_ChangHong_Spear_SummonForP2_C"] = {small=0.6, burst=0.6},
    },
    frostResistances = {
      ["BP_Monster_ChangHong_Spear_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_ChangHong_Spear_SummonForP2_C"] = {ice=-0.16, duration=-0.16},
    },
    lightningResistances = {
      ["BP_Monster_ChangHong_Spear_C"] = {damage=-0.16},
      ["BP_Monster_ChangHong_Spear_SummonForP2_C"] = {damage=0.8},
    },
    codexIcons = {
      ["BP_Monster_ChangHong_Spear_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_ChangHong_Spear_w.T_BP_Monster_ChangHong_Spear_w",
    },
    hpBase = 9000,
    qiBase = 2400.0,
    variantQi = {
      ["BP_Monster_ChangHong_Base_C"] = 0,
    },
    pressureBase = 100.0,
    variantPressure = {
      ["BP_Monster_ChangHong_Base_C"] = 0,
    },
    attackBase = 100.0,
    variantAttack = {
      ["BP_Monster_ChangHong_Base_C"] = 0,
    },
    inflictionBase = 1200.0,
    variantInfliction = {
      ["BP_Monster_ChangHong_Base_C"] = 0,
    },
    displayAsset = "/HuaShira/Characters/EliteBoss/ChangHong/SkinParts/ChangHong_Body.ChangHong_Body",
    idlePose = "/HuaShira/Characters/EliteBoss/ChangHong/Anim/ChangHong_Battle_Idle.ChangHong_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/EliteBoss/ChangHong/Weapon_Anim/ChangHong_Spear.ChangHong_Spear", parent="body", socket="weapon_r_Socket", scale3D={ X=1.2, Y=1.2, Z=1 } },
      },
    },
    displayParts = {
      { name="meshhead", asset="/HuaShira/Characters/EliteBoss/ChangHong/SkinParts/ChangHong_Head.ChangHong_Head", parent="body" },
      { name="CA_ChangHong_Hair01", asset="/HuaShira/Characters/EliteBoss/ChangHong/SkinParts/CA_ChangHong_Hair01.CA_ChangHong_Hair01", parent="body", cloth=true },
      { name="CA_ChangHong_P2_Cloth_02", asset="/HuaShira/Characters/EliteBoss/ChangHong_P2/SkinParts/Cloth/CA_SM_EliteBoss_ChangHong_render02.CA_SM_EliteBoss_ChangHong_render02", parent="body", cloth=true },
      { name="CA_ChangHong_P2_Cloth_03", asset="/HuaShira/Characters/EliteBoss/ChangHong_P2/SkinParts/Cloth/CA_SM_EliteBoss_ChangHong_render01.CA_SM_EliteBoss_ChangHong_render01", parent="body", cloth=true },
      { name="CA_ChangHong_P2_Cloth_01", asset="/HuaShira/Characters/EliteBoss/ChangHong_P2/SkinParts/Cloth/CA_SM_EliteBoss_ChangHong_render03.CA_SM_EliteBoss_ChangHong_render03", parent="body", cloth=true },
      { name="CA_ChangHong_Hair02", asset="/HuaShira/Characters/EliteBoss/ChangHong/SkinParts/CA_ChangHong_Hair02.CA_ChangHong_Hair02", parent="body", cloth=true },
    },
    moves = {
      { name = "直刺", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 2.5, impactSeconds = 0.809, pose = {asset="/HuaShira/Characters/EliteBoss/ChangHong/Anim/ChangHong_MiddleAttack_01.ChangHong_MiddleAttack_01", start=0.529, impact=0.809, finish=1.069}, shieldImpact = "contact", hitWindows = {0.8093,0.8915} },
      { name = "特殊攻击-枪尾突刺", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 1.5, impactSeconds = 0.465, pose = {asset="/HuaShira/Characters/EliteBoss/ChangHong/Anim/ChangHong_MiddleAttack_02.ChangHong_MiddleAttack_02", start=0.185, impact=0.465, finish=0.725}, shieldImpact = "contact", hitWindows = {0.4651,0.6767} },
      { name = "特殊攻击-转身踢", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 2.0, impactSeconds = 0.595, pose = {asset="/HuaShira/Characters/EliteBoss/ChangHong/Anim/ChangHong_Skill_08.ChangHong_Skill_08", start=0.315, impact=0.595, finish=0.855}, shieldImpact = "contact", hitWindows = {0.5945,0.6530} },
      { name = "二连", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 3.53, impactSeconds = 1.05, pose = {asset="/HuaShira/Characters/EliteBoss/ChangHong/Anim/ChangHong_SpecialAttack_02.ChangHong_SpecialAttack_02", start=0.770, impact=1.050, finish=1.310}, shieldImpact = "contact", hitWindows = {1.0500,1.2000,1.7737,1.9237} },
    },
  },
  ["050_LeiDang_P2"] = {
    name = "雷当：独臂虎",
    actors = { "BP_Monster_LeiDang_P2_C", "BP_Monster_LeiDang_P2_ForSeq_C" },
    capsules = {
      ["BP_Monster_LeiDang_P2_C"] = {radius=58, height=120},
      ["BP_Monster_LeiDang_P2_ForSeq_C"] = {radius=58, height=120},
    },
    frostResistances = {
      ["BP_Monster_LeiDang_P2_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_LeiDang_P2_ForSeq_C"] = {ice=-0.16, duration=-0.16},
    },
    lightningResistances = {
      ["BP_Monster_LeiDang_P2_C"] = {damage=0.3},
      ["BP_Monster_LeiDang_P2_ForSeq_C"] = {damage=0.3},
    },
    poisonResistances = {
      ["BP_Monster_LeiDang_P2_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_LeiDang_P2_ForSeq_C"] = {damage=-0.16, buildup=-0.16},
    },
    codexIcons = {
      ["BP_Monster_LeiDang_P2_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_LeiDang_P2_w.T_BP_Monster_LeiDang_P2_w",
    },
    hpBase = 10000,
    qiBase = 2400.0,
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/EliteBoss/LeiDang/SkinParts/LeiDang_P2/LeiDang_P2_Body.LeiDang_P2_Body",
    idlePose = "/HuaShira/Characters/EliteBoss/LeiDang/Anim_P2/LeiDang_P2_Battle_Idle.LeiDang_P2_Battle_Idle",
    displayParts = {
      { name="meshhair", asset="/HuaShira/Characters/EliteBoss/LeiDang/SkinParts/LeiDang_P2/LeiDang_P2_Hair01.LeiDang_P2_Hair01", parent="body" },
      { name="CA_LeiDang_P2_Cloth01", asset="/HuaShira/Characters/EliteBoss/LeiDang/SkinParts/LeiDang_P2/CA_LeiDang_P2_Cloth01.CA_LeiDang_P2_Cloth01", parent="body", cloth=true },
      { name="CA_LeiDang_P2_Cloth02", asset="/HuaShira/Characters/EliteBoss/LeiDang/SkinParts/LeiDang_P2/CA_LeiDang_P2_Cloth02.CA_LeiDang_P2_Cloth02", parent="body", cloth=true },
      { name="meshhead", asset="/HuaShira/Characters/EliteBoss/LeiDang/SkinParts/LeiDang_P2/LeiDang_P2_Head.LeiDang_P2_Head", parent="body" },
    },
    moves = {
      { name = "大脚草", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 4.1, impactSeconds = 1.48, pose = {asset="/HuaShira/Characters/EliteBoss/LeiDang/Anim_P2/LeiDang_P2_Skill_05_01.LeiDang_P2_Skill_05_01", start=1.200, impact=1.480, finish=1.740}, shieldImpact = "contact", hitWindows = {1.4801,1.5580} },
      { name = "右跳空气炮", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 2.33, impactSeconds = 0.981, pose = {asset="/HuaShira/Characters/EliteBoss/LeiDang/Anim_P2/LeiDang_P2_Skill_16_R.LeiDang_P2_Skill_16_R", start=0.701, impact=0.981, finish=1.241}, hitWindows = {0.9806,1.0139} },
      { name = "重脚", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 2.37, impactSeconds = 0.944, pose = {asset="/HuaShira/Characters/EliteBoss/LeiDang/Anim_P2/LeiDang_P2_Skill_08_Fail.LeiDang_P2_Skill_08_Fail", start=0.664, impact=0.944, finish=1.204}, shieldImpact = "contact", hitWindows = {0.9443,1.0243} },
      { name = "空气炮", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 2.5, impactSeconds = 0.962, pose = {asset="/HuaShira/Characters/EliteBoss/LeiDang/Anim_P2/LeiDang_P2_Skill_14.LeiDang_P2_Skill_14", start=0.682, impact=0.962, finish=1.222}, hitWindows = {0.9620,0.9953} },
    },
  },
  ["051_HookMan_P2"] = {
    name = "追命：六绝凶镰",
    actors = { "BP_Monster_HookMan_P2_C" },
    capsules = {
      ["BP_Monster_HookMan_P2_C"] = {radius=80, height=130},
    },
    armorWear = {
      ["BP_Monster_HookMan_P2_C"] = {contact=0.3},
    },
    bloodResistances = {
      ["BP_Monster_HookMan_P2_C"] = {small=0.3, burst=0.6},
    },
    lightningResistances = {
      ["BP_Monster_HookMan_P2_C"] = {damage=-0.3},
    },
    poisonResistances = {
      ["BP_Monster_HookMan_P2_C"] = {damage=0.3, buildup=0.3},
    },
    codexIcons = {
      ["BP_Monster_HookMan_P2_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_HookMan_P2_w.T_BP_Monster_HookMan_P2_w",
    },
    hpBase = 8000,
    qiBase = 2000.0,
    pressureBase = 85.0,
    attackBase = 85.0,
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/EliteBoss/HookMan_P2/HookMan_P2.HookMan_P2",
    idlePose = "/HuaShira/Characters/EliteBoss/HookMan_P2/Anim/HookMan_P2_Battle_Idle.HookMan_P2_Battle_Idle",
    displayParts = {
      { name="weapon_r_Socket", asset="/HuaShira/Characters/EliteBoss/HookMan/Weapon/HookMan_Hook_R.HookMan_Hook_R", parent="body", socket="weapon_r_Socket" },
      { name="weapon_l_Socket", asset="/HuaShira/Characters/EliteBoss/HookMan/Weapon/HookMan_Hook_L.HookMan_Hook_L", parent="body", socket="weapon_l_Socket" },
      { name="weapon_r_up_Socket", asset="/HuaShira/Characters/EliteBoss/HookMan/Weapon/HookMan_Hook_R.HookMan_Hook_R", parent="body", socket="weapon_r_up_Socket" },
      { name="weapon_l_up_Socket", asset="/HuaShira/Characters/EliteBoss/HookMan/Weapon/HookMan_Hook_L.HookMan_Hook_L", parent="body", socket="weapon_l_up_Socket" },
    },
    moves = {
      { name = "四手前刺", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 2.83, impactSeconds = 0.977, pose = {asset="/HuaShira/Characters/EliteBoss/HookMan_P2/Anim/HookMan_P2_HeavyAttack_B.HookMan_P2_HeavyAttack_B", start=0.697, impact=0.977, finish=1.237}, shieldImpact = "contact", hitWindows = {0.9771,1.2321} },
      { name = "左闪攻击", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 5.83, impactSeconds = 1.686, pose = {asset="/HuaShira/Characters/EliteBoss/HookMan_P2/Anim/HookMan_P2_SpecialAttack_04.HookMan_P2_SpecialAttack_04", start=1.033, impact=1.313, finish=3.134}, shieldImpact = "contact", hitWindows = {1.6860,2.0355,2.0688,2.1221,2.3167,3.0605}, contacts = {{impactSeconds=2.713, poseTime=2.686, mult=0.5, pressure=0.5}, {impactSeconds=2.767, poseTime=2.874, mult=1.2, pressure=1.2}} },
      { name = "四手二连", kind = "special", mult = 0.5, pressure = 0.5, weight = 100, costShare = 0.3, duration = 3.5, impactSeconds = 0.608, pose = {asset="/HuaShira/Characters/EliteBoss/HookMan_P2/Anim/HookMan_P2_HeavyAttack_A.HookMan_P2_HeavyAttack_A", start=0.328, impact=0.608, finish=0.868}, shieldImpact = "contact", hitWindows = {0.6084,0.7400,1.7848,1.9216} },
      { name = "正面当身GP", kind = "special", mult = 0.5, pressure = 0.5, weight = 100, costShare = 0.3, duration = 4.57, impactSeconds = 1.031, pose = {asset="/HuaShira/Characters/EliteBoss/HookMan_P2/Anim/HookMan_P2_SpecialAttack_01.HookMan_P2_SpecialAttack_01", start=0.751, impact=1.031, finish=1.291}, shieldImpact = "contact", hitWindows = {1.0311,1.1603,1.3285,1.4577,2.4078,2.5411} },
    },
  },
  ["052_BaiheDisciple"] = {
    name = "白河网者（水行网者） / 白河钓者（水行钓者） / 白河弟子（水行弟子）",
    actors = { "BP_Monster_BaiheDisciple_Base_C", "BP_Monster_BaiheDisciple_FishingNet_C", "BP_Monster_BaiheDisciple_FishRod_C", "BP_Monster_BaiheDisciple_Knife_C" },
    capsules = {
      ["BP_Monster_BaiheDisciple_Base_C"] = {radius=50, height=112},
      ["BP_Monster_BaiheDisciple_FishRod_C"] = {radius=50, height=112},
      ["BP_Monster_BaiheDisciple_FishingNet_C"] = {radius=50, height=112},
      ["BP_Monster_BaiheDisciple_Knife_C"] = {radius=50, height=112},
    },
    armorWear = {
      ["BP_Monster_BaiheDisciple_FishRod_C"] = {contact=0.2},
      ["BP_Monster_BaiheDisciple_FishingNet_C"] = {contact=0.2},
      ["BP_Monster_BaiheDisciple_Knife_C"] = {contact=0.2},
    },
    bloodResistances = {
      ["BP_Monster_BaiheDisciple_FishRod_C"] = {small=-0.16},
      ["BP_Monster_BaiheDisciple_FishingNet_C"] = {small=-0.16},
      ["BP_Monster_BaiheDisciple_Knife_C"] = {small=-0.16},
    },
    frostResistances = {
      ["BP_Monster_BaiheDisciple_FishRod_C"] = {ice=-0.3, duration=-0.3},
      ["BP_Monster_BaiheDisciple_FishingNet_C"] = {ice=-0.3, duration=-0.3},
      ["BP_Monster_BaiheDisciple_Knife_C"] = {ice=-0.3, duration=-0.3},
    },
    lightningResistances = {
      ["BP_Monster_BaiheDisciple_FishRod_C"] = {damage=-0.3},
      ["BP_Monster_BaiheDisciple_FishingNet_C"] = {damage=-0.3},
      ["BP_Monster_BaiheDisciple_Knife_C"] = {damage=-0.3},
    },
    poisonResistances = {
      ["BP_Monster_BaiheDisciple_FishRod_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_BaiheDisciple_FishingNet_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_BaiheDisciple_Knife_C"] = {damage=-0.16, buildup=-0.16},
    },
    codexNames = {
      ["BP_Monster_BaiheDisciple_FishRod_C"] = "白河钓者（水行钓者）",
      ["BP_Monster_BaiheDisciple_FishingNet_C"] = "白河网者（水行网者）",
      ["BP_Monster_BaiheDisciple_Knife_C"] = "白河弟子（水行弟子）",
    },
    codexIcons = {
      ["BP_Monster_BaiheDisciple_FishRod_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_BaiheDisciple_FishRod_w.T_BP_Monster_BaiheDisciple_FishRod_w",
      ["BP_Monster_BaiheDisciple_FishingNet_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_BaiheDisciple_FishingNet_w.T_BP_Monster_BaiheDisciple_FishingNet_w",
      ["BP_Monster_BaiheDisciple_Knife_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_BaiheDisciple_Knife_w.T_BP_Monster_BaiheDisciple_Knife_w",
    },
    remnantClasses = {
      ["/PBZCombatAsset/ActorData/Mobs/052_BaiheDisciple/BP_Monster_BaiheDisciple_FishRod.BP_Monster_BaiheDisciple_FishRod_C"] = "白河钓者（水行钓者）",
      ["/PBZCombatAsset/ActorData/Mobs/052_BaiheDisciple/BP_Monster_BaiheDisciple_FishingNet.BP_Monster_BaiheDisciple_FishingNet_C"] = "白河网者（水行网者）",
      ["/PBZCombatAsset/ActorData/Mobs/052_BaiheDisciple/BP_Monster_BaiheDisciple_Knife.BP_Monster_BaiheDisciple_Knife_C"] = "白河弟子（水行弟子）",
    },
    trainerRegions = {
      ["BP_Monster_BaiheDisciple_FishRod_C"] = "MeiGuHu",
      ["BP_Monster_BaiheDisciple_FishingNet_C"] = "MeiGuHu",
      ["BP_Monster_BaiheDisciple_Knife_C"] = "FuJiZhiLin",
    },
    hpBase = 800,
    qiBase = 800.0,
    variantQi = {
      ["BP_Monster_BaiheDisciple_Base_C"] = 0,
      ["BP_Monster_BaiheDisciple_FishRod_C"] = 400.0,
    },
    pressureBase = 100.0,
    variantPressure = {
      ["BP_Monster_BaiheDisciple_Base_C"] = 0,
    },
    attackBase = 100.0,
    variantAttack = {
      ["BP_Monster_BaiheDisciple_Base_C"] = 0,
    },
    inflictionBase = 1000.0,
    variantInfliction = {
      ["BP_Monster_BaiheDisciple_Base_C"] = 0,
    },
    displayAsset = "/HuaShira/Characters/Monster/BaiHe_Village/BaiHe_FishNet.BaiHe_FishNet",
    idlePose = "/HuaShira/Characters/Monster/BaiHe_Village/Anim/BaiHe_FishNet/BaiHe_FishNet_Battle_Idle.BaiHe_FishNet_Battle_Idle",
    weaponSets = {
      {
      },
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/Monster/BaiHe_Village/Weapon/BaiHe_FishRod_Weapon.BaiHe_FishRod_Weapon", parent="body", socket="weapon_r_Socket" },
      },
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/Monster/BaiHe_Village/Weapon/BaiHe_Student_Knife.BaiHe_Student_Knife", parent="body", socket="weapon_r_Socket" },
      },
    },
    weaponSet = 1,
    variantWeaponSet = {
      ["BP_Monster_BaiheDisciple_FishRod_C"] = 2,
      ["BP_Monster_BaiheDisciple_Knife_C"] = 3,
    },
    variants = {
      ["BP_Monster_BaiheDisciple_Knife_C"] = {
        displayAsset = "/HuaShira/Characters/Monster/BaiHe_Village/SkinParts/BaiHe_Student/BaiHe_Student_Body.BaiHe_Student_Body",
        displayParts = {
          { name="CA_BaiHe_Student_Cloth01", asset="/HuaShira/Characters/Monster/BaiHe_Village/SkinParts/BaiHe_Student/CA_BaiHe_Student_Cloth01.CA_BaiHe_Student_Cloth01", parent="body", cloth=true },
        },
        idlePose = "/HuaShira/Characters/Monster/BaiHe_Village/Anim/BaiHe_FishNet/BaiHe_FishNet_Battle_Idle.BaiHe_FishNet_Battle_Idle",
        moves = {
          { name = "划两刀", kind = "normal", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0, duration = 1.73, impactSeconds = 0.302, pose = {asset="/HuaShira/Characters/Monster/BaiHe_Village/Anim/BaiHe_Student/BaiHe_Student_SpecialAttack_06.BaiHe_Student_SpecialAttack_06", start=0.022, impact=0.302, finish=0.562}, shieldImpact = "contact", travelCm = 12.58 },
          { name = "跳突进戳划", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.3, duration = 2.53, impactSeconds = 0.602, pose = {asset="/HuaShira/Characters/Monster/BaiHe_Village/Anim/BaiHe_Student/BaiHe_Student_SpecialAttack_05.BaiHe_Student_SpecialAttack_05", start=0.322, impact=0.602, finish=0.862}, shieldImpact = "contact", travelCm = 29.12 },
          { name = "换轴L", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.3, duration = 3.77, impactSeconds = 2.057, pose = {asset="/HuaShira/Characters/Monster/BaiHe_Village/Anim/BaiHe_Student/BaiHe_Student_SpecialAttack_07.BaiHe_Student_SpecialAttack_07", start=1.777, impact=2.057, finish=2.317}, shieldImpact = "contact", travelCm = 702.6 },
          { name = "换轴R", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.3, duration = 3.8, impactSeconds = 2.002, pose = {asset="/HuaShira/Characters/Monster/BaiHe_Village/Anim/BaiHe_Student/BaiHe_Student_SpecialAttack_08.BaiHe_Student_SpecialAttack_08", start=1.722, impact=2.002, finish=2.262}, shieldImpact = "contact", travelCm = 608.16 },
        },
      },
    },
    moves = {
      { name = "跳起来扇一巴掌", kind = "normal", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0, duration = 3.03, impactSeconds = 0.802, pose = {asset="/HuaShira/Characters/Monster/BaiHe_Village/Anim/BaiHe_FishNet/BaiHe_FishNet_SpecialAttack_01.BaiHe_FishNet_SpecialAttack_01", start=0.522, impact=0.802, finish=1.062}, shieldImpact = "contact", hitWindows = {0.8023,0.9523} },
      { name = "左横扫一脚", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 2.3, impactSeconds = 0.695, pose = {asset="/HuaShira/Characters/Monster/BaiHe_Village/Anim/BaiHe_FishNet/BaiHe_FishNet_SpecialAttack_02.BaiHe_FishNet_SpecialAttack_02", start=0.415, impact=0.695, finish=0.955}, shieldImpact = "contact", hitWindows = {0.6952,0.8452} },
      { name = "头槌往前顶", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 2.33, impactSeconds = 0.625, pose = {asset="/HuaShira/Characters/Monster/BaiHe_Village/Anim/BaiHe_FishNet/BaiHe_FishNet_Skill_01.BaiHe_FishNet_Skill_01", start=0.345, impact=0.625, finish=0.885}, shieldImpact = "contact", hitWindows = {0.6250,0.7750} },
      { name = "跳突进戳划", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 2.53, impactSeconds = 0.602, pose = {asset="/HuaShira/Characters/Monster/BaiHe_Village/Anim/BaiHe_Student/BaiHe_Student_SpecialAttack_05.BaiHe_Student_SpecialAttack_05", start=0.322, impact=0.602, finish=0.862}, shieldImpact = "contact", travelCm = 29.12, hitWindows = {0.6018,0.7518,0.9838,1.1338} },
    },
  },
  ["053_ChangHong_P2"] = {
    name = "长鸿：雷电枪骑",
    actors = { "BP_Monster_ChangHong_P2_C", "BP_Monster_ChangHong_P2_Base_C" },
    capsules = {
      ["BP_Monster_ChangHong_P2_C"] = {radius=50.4, height=115.2},
    },
    armorWear = {
      ["BP_Monster_ChangHong_P2_C"] = {contact=3},
    },
    bloodResistances = {
      ["BP_Monster_ChangHong_P2_C"] = {small=0.6, burst=0.6},
    },
    frostResistances = {
      ["BP_Monster_ChangHong_P2_C"] = {ice=-0.16, duration=-0.16},
    },
    lightningResistances = {
      ["BP_Monster_ChangHong_P2_C"] = {damage=-0.16},
    },
    poisonResistances = {
      ["BP_Monster_ChangHong_P2_C"] = {damage=0.3, buildup=0.3},
    },
    codexIcons = {
      ["BP_Monster_ChangHong_P2_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_ChangHong_P2_w.T_BP_Monster_ChangHong_P2_w",
    },
    hpBase = 10000,
    qiBase = 3000.0,
    variantQi = {
      ["BP_Monster_ChangHong_P2_Base_C"] = 0,
    },
    pressureBase = 100.0,
    variantPressure = {
      ["BP_Monster_ChangHong_P2_Base_C"] = 0,
    },
    attackBase = 100.0,
    variantAttack = {
      ["BP_Monster_ChangHong_P2_Base_C"] = 0,
    },
    inflictionBase = 1200.0,
    variantInfliction = {
      ["BP_Monster_ChangHong_P2_Base_C"] = 0,
    },
    displayAsset = "/HuaShira/Characters/EliteBoss/ChangHong_P2/SkinParts/ChangHongP2_Body_01.ChangHongP2_Body_01",
    displayFitFraction = 0.46,
    idlePose = "/HuaShira/Characters/EliteBoss/ChangHong_P2/Anim/ChangHong_P2_Battle_Idle.ChangHong_P2_Battle_Idle",
    displayParts = {
      { name="CA_ChangHong_Hair01", asset="/HuaShira/Characters/EliteBoss/ChangHong/SkinParts/CA_ChangHong_Hair01.CA_ChangHong_Hair01", parent="body", cloth=true },
      { name="CA_ChangHong_Hair02", asset="/HuaShira/Characters/EliteBoss/ChangHong/SkinParts/CA_ChangHong_Hair02.CA_ChangHong_Hair02", parent="body", cloth=true },
      { name="CA_ChangHong_P2_Cloth_01", asset="/HuaShira/Characters/EliteBoss/ChangHong_P2/SkinParts/Cloth/CA_SM_EliteBoss_ChangHong_render03.CA_SM_EliteBoss_ChangHong_render03", parent="body", cloth=true },
      { name="CA_ChangHong_P2_Cloth_02", asset="/HuaShira/Characters/EliteBoss/ChangHong_P2/SkinParts/Cloth/CA_SM_EliteBoss_ChangHong_render02.CA_SM_EliteBoss_ChangHong_render02", parent="body", cloth=true },
      { name="CA_ChangHong_P2_Cloth_03", asset="/HuaShira/Characters/EliteBoss/ChangHong_P2/SkinParts/Cloth/CA_SM_EliteBoss_ChangHong_render01.CA_SM_EliteBoss_ChangHong_render01", parent="body", cloth=true },
      { name="CA_ChangHong_P2_HorseCloth_01", asset="/HuaShira/Characters/EliteBoss/ChangHong_P2/SkinParts/Cloth/CA_SM_EliteBoss_ChangHong_Horse_Udim_render01.CA_SM_EliteBoss_ChangHong_Horse_Udim_render01", parent="body", cloth=true },
      { name="CA_ChangHong_P2_HorseCloth_02", asset="/HuaShira/Characters/EliteBoss/ChangHong_P2/SkinParts/Cloth/CA_SM_EliteBoss_ChangHong_Horse_Udim_render02.CA_SM_EliteBoss_ChangHong_Horse_Udim_render02", parent="body", cloth=true },
      { name="Weapon Mesh", asset="/HuaShira/Characters/EliteBoss/ChangHong/Weapon_Anim/ChangHong_Spear.ChangHong_Spear", parent="body", socket="Bn_12", pitch=-90, scale=1.2 },
      { name="meshhead", asset="/HuaShira/Characters/EliteBoss/ChangHong/SkinParts/ChangHong_Head.ChangHong_Head", parent="body" },
      { name="CA_ChangHong_Spear_Hair", asset="/HuaShira/Characters/EliteBoss/ChangHong/Weapon_Anim/SkinParts/CA_ChangHong_Spear_Hair.CA_ChangHong_Spear_Hair", parent="Weapon Mesh", cloth=true },
      { name="meshBeard", asset="/HuaShira/Characters/EliteBoss/ChangHong/SkinParts/ChangHong_Beard.ChangHong_Beard", parent="meshhead" },
    },
    moves = {
      { name = "前跑冲刺戳", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 3.27, impactSeconds = 1.313, pose = {asset="/HuaShira/Characters/EliteBoss/ChangHong_P2/Anim/Attack/ChangHong_P2_SpecialAttack_03_End.ChangHong_P2_SpecialAttack_03_End", start=1.033, impact=1.313, finish=1.573}, shieldImpact = "contact", hitWindows = {1.3131,1.3711,1.4275,1.6218} },
      { name = "特殊攻击-攻击左前跳", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 2.83, impactSeconds = 0.942, pose = {asset="/HuaShira/Characters/EliteBoss/ChangHong_P2/Anim/Attack/ChangHong_P2_MiddleAttack_L_01.ChangHong_P2_MiddleAttack_L_01", start=0.662, impact=0.942, finish=1.202}, shieldImpact = "contact", hitWindows = {0.9415,1.0915} },
      { name = "特殊攻击-人马分离前踢", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 3.63, impactSeconds = 1.018, pose = {asset="/HuaShira/Characters/EliteBoss/ChangHong_P2/Anim/Attack/ChangHong_P2_SpecialAttack_07_D.ChangHong_P2_SpecialAttack_07_D", start=0.738, impact=1.018, finish=1.278}, electrified = 1, shieldImpact = "contact", hitWindows = {1.0179,1.1140} },
      { name = "特殊攻击-原地攻击右", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 4.47, impactSeconds = 1.195, pose = {asset="/HuaShira/Characters/EliteBoss/ChangHong_P2/Anim/Attack/ChangHong_P2_MiddleAttack_R_02.ChangHong_P2_MiddleAttack_R_02", start=0.915, impact=1.195, finish=1.455}, shieldImpact = "contact", hitWindows = {1.1945,1.3261} },
    },
  },
  ["054_ZuoShang"] = {
    name = "组织冥主：左殇 / 组织冥主：左殇（银发）",
    actors = { "BP_Monster_ZuoShang_C", "BP_Monster_ZuoShang_Ending_C" },
    capsules = {
      ["BP_Monster_ZuoShang_C"] = {radius=48, height=100},
      ["BP_Monster_ZuoShang_Ending_C"] = {radius=48, height=100},
    },
    armorWear = {
      ["BP_Monster_ZuoShang_C"] = {contact=3},
      ["BP_Monster_ZuoShang_Ending_C"] = {contact=3},
    },
    frostResistances = {
      ["BP_Monster_ZuoShang_C"] = {ice=1, duration=1},
      ["BP_Monster_ZuoShang_Ending_C"] = {ice=1, duration=1},
    },
    lightningResistances = {
      ["BP_Monster_ZuoShang_C"] = {damage=-0.16},
      ["BP_Monster_ZuoShang_Ending_C"] = {damage=-0.16},
    },
    poisonResistances = {
      ["BP_Monster_ZuoShang_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_ZuoShang_Ending_C"] = {damage=-0.16, buildup=-0.16},
    },
    codexNames = {
      ["BP_Monster_ZuoShang_C"] = "组织冥主：左殇",
      ["BP_Monster_ZuoShang_Ending_C"] = "组织冥主：左殇（银发）",
    },
    codexIcons = {
      ["BP_Monster_ZuoShang_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_ZuoShang_w.T_BP_Monster_ZuoShang_w",
      ["BP_Monster_ZuoShang_Ending_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_ZuoShang_Ending_w.T_BP_Monster_ZuoShang_Ending_w",
    },
    hpBase = 8000,
    variantHp = {
      ["BP_Monster_ZuoShang_Ending_C"] = 11000.0,
    },
    qiBase = 2400.0,
    variantQi = {
      ["BP_Monster_ZuoShang_Ending_C"] = 3000.0,
    },
    pressureBase = 150.0,
    variantPressure = {
      ["BP_Monster_ZuoShang_Ending_C"] = 120.0,
    },
    attackBase = 300.0,
    variantAttack = {
      ["BP_Monster_ZuoShang_Ending_C"] = 120.0,
    },
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/Hero/ZuoShang/SkinParts/ZuoShang_Body.ZuoShang_Body",
    idlePose = "/HuaShira/Characters/Hero/ZuoShang/Anim/ZuoShang_Battle_Idle.ZuoShang_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r", asset="/HuaShira/Characters/Hero/ZuoShang/Weapon/ZuoShang_Sword.ZuoShang_Sword", parent="body", socket="weapon_r" },
      },
    },
    displayParts = {
      { name="MeshHead", asset="/HuaShira/Characters/Hero/ZuoShang/SkinParts/ZuoShang_Head.ZuoShang_Head", parent="body" },
      { name="CA_Cloth", asset="/HuaShira/Characters/Hero/ZuoShang/SkinParts/CA_ZuoShang_Cloth01.CA_ZuoShang_Cloth01", parent="body", cloth=true },
      { name="CA_Hair", asset="/HuaShira/Characters/Hero/ZuoShang/SkinParts/Cloth/CA_ZuoShang_P2_Hair01.CA_ZuoShang_P2_Hair01", parent="MeshHead", cloth=true, materials={ [0]="/Game/PBZContent/Characters/EliteBoss/ZuoShang/Material/V02/Hair01/MI_EliteBoss_ZuoShang_P1_HairCard.MI_EliteBoss_ZuoShang_P1_HairCard", [1]="/Game/PBZContent/Characters/EliteBoss/ZuoShang/Material/V02/Hair01/MI_EliteBoss_ZuoShang_P1_HairCard.MI_EliteBoss_ZuoShang_P1_HairCard", [2]="/Game/PBZContent/Characters/EliteBoss/ZuoShang/Material/V02/Hair01/MI_EliteBoss_ZuoShang_P1_HairCard.MI_EliteBoss_ZuoShang_P1_HairCard", [3]="/Game/PBZContent/Characters/EliteBoss/ZuoShang/Material/V02/Hair01/MI_EliteBoss_ZuoShang_P1_HairCard.MI_EliteBoss_ZuoShang_P1_HairCard" } },
      { name="meshBrowLashCard", asset="/HuaShira/Characters/Hero/ZuoShang/SkinParts/ZuoShang_BrowLashCard.ZuoShang_BrowLashCard", parent="MeshHead" },
    },
    variants = {
      ["BP_Monster_ZuoShang_Ending_C"] = {
        displayParts = {
          { name="MeshHead", asset="/HuaShira/Characters/Hero/ZuoShang/SkinParts/ZuoShang_Head.ZuoShang_Head", parent="body" },
          { name="CA_Cloth", asset="/HuaShira/Characters/Hero/ZuoShang/SkinParts/CA_ZuoShang_Cloth01.CA_ZuoShang_Cloth01", parent="body", cloth=true },
          { name="CA_Hair", asset="/HuaShira/Characters/Hero/ZuoShang/SkinParts/Cloth/CA_ZuoShang_P2_Hair01.CA_ZuoShang_P2_Hair01", parent="MeshHead", cloth=true },
          { name="meshBrowLashCard", asset="/HuaShira/Characters/Hero/ZuoShang/SkinParts/ZuoShang_BrowLashCard.ZuoShang_BrowLashCard", parent="MeshHead" },
        },
      },
    },
    moves = {
      { name = "重攻击", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 2.57, impactSeconds = 0.912, pose = {asset="/HuaShira/Characters/Hero/ZuoShang/Anim/ZuoShang_Skill_08_BanBen1.ZuoShang_Skill_08_BanBen1", start=0.632, impact=0.912, finish=1.172}, shieldImpact = "contact", hitWindows = {0.9118,0.9846} },
      { name = "穿身突进", kind = "special", mult = 1.0, pressure = 1, weight = 150, costShare = 0.4, duration = 3.17, impactSeconds = 1.439, pose = {asset="/HuaShira/Characters/Hero/ZuoShang/Anim/ZuoShang_Skill_10.ZuoShang_Skill_10", start=1.159, impact=1.439, finish=1.699}, shieldImpact = "contact", hitWindows = {1.4394,1.5036} },
      { name = "脚踢转剑后撤", kind = "special", mult = 0.15, pressure = 0.15, weight = 150, costShare = 0.2, duration = 3.57, impactSeconds = 1.029, pose = {asset="/HuaShira/Characters/Hero/ZuoShang/Anim/ZuoShang_Skill_18.ZuoShang_Skill_18", start=0.749, impact=1.029, finish=1.289}, shieldImpact = "contact", hitWindows = {1.0291,1.1039,1.2003,1.2751,1.3897,1.4645,1.5749,1.6497,1.7803,1.8551,1.9684,2.0432,2.1490,2.2238} },
      { name = "特殊攻击-中位移斩", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 2.57, impactSeconds = 0.872, pose = {asset="/HuaShira/Characters/Hero/ZuoShang/Anim/ZuoShang_MiddleAttack_01.ZuoShang_MiddleAttack_01", start=0.592, impact=0.872, finish=1.132}, shieldImpact = "contact", hitWindows = {0.8716,0.9778} },
    },
  },
  ["055_ZuoShang_Young"] = {
    name = "少年左殇",
    actors = { "BP_Monster_ZuoShang_Young_Tutorial_C" },
    capsules = {
      ["BP_Monster_ZuoShang_Young_Tutorial_C"] = {radius=45, height=80},
    },
    bloodResistances = {
      ["BP_Monster_ZuoShang_Young_Tutorial_C"] = {small=-0.16},
    },
    lightningResistances = {
      ["BP_Monster_ZuoShang_Young_Tutorial_C"] = {damage=0.3},
    },
    codexIcons = {
      ["BP_Monster_ZuoShang_Young_Tutorial_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_ZuoShang_Young_Tutorial_w.T_BP_Monster_ZuoShang_Young_Tutorial_w",
    },
    hpBase = 2900,
    qiBase = 1400.0,
    pressureBase = 60.0,
    attackBase = 100.0,
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/Hero/Young_ZuoShang/ZuoShang_Young_Invs.ZuoShang_Young_Invs",
    idlePose = "/HuaShira/Characters/Hero/Young_ZuoShang/Anim/ZuoShang_Young_Battle_Idle.ZuoShang_Young_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r", asset="/HuaShira/Characters/Hero/Young_ZuoShang/Weapon/ZuoShang_Young_WoodenSword.ZuoShang_Young_WoodenSword", parent="body", socket="weapon_r" },
      },
    },
    displayParts = {
      { name="CA_SM_ZuoShang_Young_cloth1", asset="/HuaShira/Characters/Hero/Young_ZuoShang/Cloth/CA_SM_ZuoShang_Young_cloth01.CA_SM_ZuoShang_Young_cloth01", parent="body", cloth=true },
      { name="CA_SM_ZuoShang_Young_hair01", asset="/HuaShira/Characters/Hero/Young_ZuoShang/skinParts/CA_ZuoShang_young_Hair01.CA_ZuoShang_young_Hair01", parent="body", cloth=true },
      { name="meshhead", asset="/HuaShira/Characters/Hero/Young_ZuoShang/skinParts/ZuoShang_Young_Head.ZuoShang_Young_Head", parent="body" },
      { name="CA_SM_ZuoShang_Young_cloth", asset="/HuaShira/Characters/Hero/Young_ZuoShang/Cloth/CA_SM_ZuoShang_Young_cloth.CA_SM_ZuoShang_Young_cloth", parent="body", cloth=true },
      { name="meshbody", asset="/HuaShira/Characters/Hero/Young_ZuoShang/skinParts/ZuoShang_Young_Body.ZuoShang_Young_Body", parent="body" },
    },
    moves = {
      { name = "少年 · 重攻击 · 03", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 2.5, impactSeconds = 0.853, pose = {asset="/HuaShira/Characters/Hero/Young_ZuoShang/Anim/ZuoShang_Young_SpecialAttack_02_B.ZuoShang_Young_SpecialAttack_02_B", start=0.573, impact=0.853, finish=1.113}, shieldImpact = "contact", hitWindows = {0.8532,0.9177} },
      { name = "少年 · 特殊攻击 · 02", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 2.46, impactSeconds = 0.772, pose = {asset="/HuaShira/Characters/Hero/Young_ZuoShang/Anim/ZuoShang_Young_Skill_11_BanBen2.ZuoShang_Young_Skill_11_BanBen2", start=0.492, impact=0.772, finish=1.032}, shieldImpact = "contact", hitWindows = {0.7723,0.8523} },
      { name = "少年 · 技能 · 04", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 3.37, impactSeconds = 1.277, pose = {asset="/HuaShira/Characters/Hero/Young_ZuoShang/Anim/ZuoShang_Young_Skill_11_BanBen1.ZuoShang_Young_Skill_11_BanBen1", start=0.997, impact=1.277, finish=1.537}, shieldImpact = "contact", hitWindows = {1.2771,1.3658} },
      { name = "少年 · 技能 · 02", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 4.37, impactSeconds = 0.92, pose = {asset="/HuaShira/Characters/Hero/Young_ZuoShang/Anim/ZuoShang_Young_SpecialAttack_02_C.ZuoShang_Young_SpecialAttack_02_C", start=0.640, impact=0.920, finish=1.180}, shieldImpact = "contact", hitWindows = {0.9196,0.9796,1.5494,1.6294,2.6994,2.7900} },
    },
  },
  ["056_YouLong"] = {
    name = "发狂的水行帮主：游龙 / 水行帮主：游龙",
    actors = { "BP_Monster_YouLong_Harpoon_C", "BP_Monster_YouLong_SecondBrother_C" },
    capsules = {
      ["BP_Monster_YouLong_Harpoon_C"] = {radius=46.2, height=105.6},
      ["BP_Monster_YouLong_SecondBrother_C"] = {radius=46.2, height=105.6},
    },
    armorWear = {
      ["BP_Monster_YouLong_Harpoon_C"] = {contact=0.3},
      ["BP_Monster_YouLong_SecondBrother_C"] = {contact=0.3},
    },
    frostResistances = {
      ["BP_Monster_YouLong_Harpoon_C"] = {ice=-0.3, duration=-0.3},
      ["BP_Monster_YouLong_SecondBrother_C"] = {ice=-0.3, duration=-0.3},
    },
    lightningResistances = {
      ["BP_Monster_YouLong_Harpoon_C"] = {damage=-0.3},
      ["BP_Monster_YouLong_SecondBrother_C"] = {damage=-0.3},
    },
    codexNames = {
      ["BP_Monster_YouLong_Harpoon_C"] = "发狂的水行帮主：游龙",
      ["BP_Monster_YouLong_SecondBrother_C"] = "水行帮主：游龙",
    },
    codexIcons = {
      ["BP_Monster_YouLong_Harpoon_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_YouLong_Harpoon_w.T_BP_Monster_YouLong_Harpoon_w",
      ["BP_Monster_YouLong_SecondBrother_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_YouLong_SecondBrother_w.T_BP_Monster_YouLong_SecondBrother_w",
    },
    hpBase = 9000,
    qiBase = 2400.0,
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/EliteMonster/YouLong/YouLong.YouLong",
    appearance = { scale={ X=1.1, Y=1.1, Z=1.1 }, materials={ [1]="/Game/PBZContent/Characters/EliteMonster/YuuLoong/Material/MI_EliteMonster_YuuLoong_Cloth_UDIM_Cracked.MI_EliteMonster_YuuLoong_Cloth_UDIM_Cracked" } },
    idlePose = "/HuaShira/Characters/EliteMonster/YouLong/Anim/YouLong_Battle_Idle.YouLong_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r_Socket", asset="/HuaShira/Weapon/Monster/YouLong/YouLong_Weapon.YouLong_Weapon", parent="body", socket="weapon_r_Socket" },
      },
      {
        { name="weapon_r_Socket", asset="/HuaShira/Weapon/Monster/FishMan/FishMan_YuCha.FishMan_YuCha", parent="body", socket="weapon_r_Socket", location={ X=4.518745e-08, Y=0, Z=14.33894 } },
      },
    },
    weaponSet = 1,
    variantWeaponSet = {
      ["BP_Monster_YouLong_SecondBrother_C"] = 2,
    },
    variants = {
      ["BP_Monster_YouLong_SecondBrother_C"] = {
        appearance = { scale={ X=1.1, Y=1.1, Z=1.1 } },
        idlePose = "/HuaShira/Characters/EliteMonster/YouLong/Anim/YouLong_Battle_Idle.YouLong_Battle_Idle",
        moves = {
          { name = "转身斜劈", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 2.03, impactSeconds = 0.684, pose = {asset="/HuaShira/Characters/EliteMonster/YouLong/Anim/YouLong_HeavyAttack_02.YouLong_HeavyAttack_02", start=0.404, impact=0.684, finish=0.944}, shieldImpact = "contact", hitWindows = {0.6838,0.8338} },
          { name = "2连体术", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 2.9, impactSeconds = 0.633, pose = {asset="/HuaShira/Characters/EliteMonster/YouLong/Anim/YouLong_SpecialAttack_05_C.YouLong_SpecialAttack_05_C", start=0.353, impact=0.633, finish=0.893}, shieldImpact = "contact", hitWindows = {0.6325,0.8604,1.2327,1.6454} },
          { name = "远程发二连波", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.4, duration = 4.0, impactSeconds = 1.075, pose = {asset="/HuaShira/Characters/EliteMonster/YouLong/Anim/YouLong_Skill_03.YouLong_Skill_03", start=0.795, impact=1.075, finish=1.335}, shieldImpact = "projectile", hitWindows = {1.0751,2.4718} },
          { name = "黑光骑脸", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.5, duration = 4.8, impactSeconds = 1.562, pose = {asset="/HuaShira/Characters/EliteMonster/YouLong/Anim/YouLong_Skill_02.YouLong_Skill_02", start=1.282, impact=1.562, finish=1.822}, shieldImpact = "contact", hitWindows = {1.5622,1.7078} },
        },
      },
    },
    moves = {
      { name = "转身斜劈", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 2.03, impactSeconds = 0.684, pose = {asset="/HuaShira/Characters/EliteMonster/YouLong/Anim/YouLong_HeavyAttack_02.YouLong_HeavyAttack_02", start=0.404, impact=0.684, finish=0.944}, shieldImpact = "contact", hitWindows = {0.6838,0.8338} },
      { name = "2连体术", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 2.9, impactSeconds = 0.633, pose = {asset="/HuaShira/Characters/EliteMonster/YouLong/Anim/YouLong_SpecialAttack_05_C.YouLong_SpecialAttack_05_C", start=0.353, impact=0.633, finish=0.893}, shieldImpact = "contact", hitWindows = {0.6325,0.8604,1.2327,1.6454} },
      { name = "远程发二连波", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.4, duration = 4.0, impactSeconds = 1.075, pose = {asset="/HuaShira/Characters/EliteMonster/YouLong/Anim/YouLong_Skill_03.YouLong_Skill_03", start=0.795, impact=1.075, finish=1.335}, shieldImpact = "projectile", hitWindows = {1.0751,2.4718} },
      { name = "游泳攻击01", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 4.53, impactSeconds = 2.597, pose = {asset="/HuaShira/Characters/EliteMonster/YouLong/Anim/YouLong_SpecialAttack_01_Front.YouLong_SpecialAttack_01_Front", start=2.317, impact=2.597, finish=2.857}, shieldImpact = "contact", hitWindows = {2.5970,2.8184} },
    },
  },
  ["057_WanJun"] = {
    name = "巨锤客：万钧",
    actors = { "BP_Monster_WanJun_Base_C", "BP_Monster_WanJun_JinGua_C" },
    capsules = {
      ["BP_Monster_WanJun_JinGua_C"] = {radius=110, height=230},
    },
    armorWear = {
      ["BP_Monster_WanJun_JinGua_C"] = {contact=3},
    },
    bloodResistances = {
      ["BP_Monster_WanJun_JinGua_C"] = {small=-0.3},
    },
    frostResistances = {
      ["BP_Monster_WanJun_JinGua_C"] = {ice=0.3, duration=0.3},
    },
    poisonResistances = {
      ["BP_Monster_WanJun_JinGua_C"] = {damage=-0.3, buildup=-0.3},
    },
    codexIcons = {
      ["BP_Monster_WanJun_JinGua_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_WanJun_JinGua_w.T_BP_Monster_WanJun_JinGua_w",
    },
    hpBase = 12000,
    qiBase = 4000.0,
    variantQi = {
      ["BP_Monster_WanJun_Base_C"] = 0,
    },
    pressureBase = 130.0,
    variantPressure = {
      ["BP_Monster_WanJun_Base_C"] = 0,
    },
    attackBase = 130.0,
    variantAttack = {
      ["BP_Monster_WanJun_Base_C"] = 0,
    },
    inflictionBase = 1200.0,
    variantInfliction = {
      ["BP_Monster_WanJun_Base_C"] = 0,
    },
    displayAsset = "/HuaShira/Characters/EliteMonster/WanJun/SkinParts/WanJun_Body.WanJun_Body",
    idlePose = "/HuaShira/Characters/EliteMonster/WanJun/Anim/WanJun_Battle_Idle.WanJun_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/EliteMonster/WanJun/Weapon/WanJun_Weapon.WanJun_Weapon", parent="body", socket="weapon_r_Socket" },
      },
    },
    displayParts = {
      { name="SkeletalMesh", asset="/HuaShira/Characters/EliteMonster/WanJun/SkinParts/WanJun_Cloth_00.WanJun_Cloth_00", parent="body" },
    },
    moves = {
      { name = "TurnATK-打左侧", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 3.47, impactSeconds = 1.157, pose = {asset="/HuaShira/Characters/EliteMonster/WanJun/Anim/WanJun_SpecialAttack_09_L.WanJun_SpecialAttack_09_L", start=0.877, impact=1.157, finish=1.417}, shieldImpact = "contact", hitWindows = {1.1567,1.5209} },
      { name = "正面双手锤", kind = "special", mult = 1.0, pressure = 1, weight = 200, costShare = 0.4, duration = 4.2, impactSeconds = 0.81, pose = {asset="/HuaShira/Characters/EliteMonster/WanJun/Anim/WanJun_Skill_02_A.WanJun_Skill_02_A", start=0.530, impact=0.810, finish=1.070}, shieldImpact = "contact", hitWindows = {0.8100,0.8771} },
      { name = "特殊攻击-冲刺突进", kind = "special", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0.5, duration = 8.67, impactSeconds = 2.127, pose = {asset="/HuaShira/Characters/EliteMonster/WanJun/Anim/WanJun_SpecialAttack_07.WanJun_SpecialAttack_07", start=1.847, impact=2.127, finish=2.387}, shieldImpact = "contact", hitWindows = {2.1272,2.2744} },
      { name = "大圈圈横扫", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 3.93, impactSeconds = 1.779, pose = {asset="/HuaShira/Characters/EliteMonster/WanJun/Anim/WanJun_Middle_Attack_01.WanJun_Middle_Attack_01", start=1.499, impact=1.779, finish=2.039}, shieldImpact = "contact", hitWindows = {1.7794,2.0041} },
    },
  },
  ["058_MadDoctor"] = {
    name = "失心医者 / 神医：谢秋冬",
    actors = { "BP_Monster_MadDoctor_C", "BP_Monster_MadDoctor_Base_C", "BP_Monster_Maddoctor_Elite_C", "BP_Monster_EMei_Base_Sacrifice_C" },
    capsules = {
      ["BP_Monster_MadDoctor_C"] = {radius=42, height=120},
      ["BP_Monster_Maddoctor_Elite_C"] = {radius=42, height=120},
    },
    armorWear = {
      ["BP_Monster_MadDoctor_C"] = {contact=0.3},
      ["BP_Monster_Maddoctor_Elite_C"] = {contact=0.3},
    },
    bloodResistances = {
      ["BP_Monster_EMei_Base_Sacrifice_C"] = {small=-0.16, burst=-0.16},
    },
    frostResistances = {
      ["BP_Monster_MadDoctor_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_Maddoctor_Elite_C"] = {ice=0.3, duration=0.3},
    },
    lightningResistances = {
      ["BP_Monster_EMei_Base_Sacrifice_C"] = {damage=0.3},
      ["BP_Monster_MadDoctor_C"] = {damage=0.3},
      ["BP_Monster_Maddoctor_Elite_C"] = {damage=0.3},
    },
    poisonResistances = {
      ["BP_Monster_EMei_Base_Sacrifice_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_MadDoctor_C"] = {damage=0.6, buildup=0.6},
      ["BP_Monster_Maddoctor_Elite_C"] = {damage=0.6, buildup=0.6},
    },
    codexNames = {
      ["BP_Monster_MadDoctor_C"] = "失心医者",
      ["BP_Monster_Maddoctor_Elite_C"] = "神医：谢秋冬",
    },
    codexIcons = {
      ["BP_Monster_MadDoctor_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_MadDoctor_w.T_BP_Monster_MadDoctor_w",
      ["BP_Monster_Maddoctor_Elite_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_Maddoctor_Elite_w.T_BP_Monster_Maddoctor_Elite_w",
    },
    remnantClasses = {
      ["/PBZCombatAsset/ActorData/Mobs/058_MadDoctor/BP_Monster_MadDoctor.BP_Monster_MadDoctor_C"] = "失心医者",
    },
    trainerRegions = {
      ["BP_Monster_MadDoctor_C"] = "PangZhen",
    },
    hpBase = 1200,
    variantHp = {
      ["BP_Monster_EMei_Base_Sacrifice_C"] = 660.0,
      ["BP_Monster_Maddoctor_Elite_C"] = 4800.0,
    },
    qiBase = 800.0,
    variantQi = {
      ["BP_Monster_MadDoctor_Base_C"] = 0,
      ["BP_Monster_Maddoctor_Elite_C"] = 1700.0,
    },
    pressureBase = 100.0,
    variantPressure = {
      ["BP_Monster_MadDoctor_Base_C"] = 0,
    },
    attackBase = 100.0,
    variantAttack = {
      ["BP_Monster_MadDoctor_Base_C"] = 0,
    },
    inflictionBase = 1000.0,
    variantInfliction = {
      ["BP_Monster_MadDoctor_Base_C"] = 0,
    },
    displayAsset = "/HuaShira/Characters/Monster/MadDocter/MadDoctors.MadDoctors",
    idlePose = "/HuaShira/Characters/Monster/MadDocter/Anim/MadDoctors_Battle_Idle.MadDoctors_Battle_Idle",
    moves = {
      { name = "攻击甩一下", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 2.57, impactSeconds = 0.825, pose = {asset="/HuaShira/Characters/Monster/MadDocter/Anim/MadDoctors_LightAttack.MadDoctors_LightAttack", start=0.545, impact=0.825, finish=1.085}, shieldImpact = "contact", hitWindows = {0.8247,0.9461} },
      { name = "攻击甩两下", kind = "special", mult = 0.7, pressure = 0.7, weight = 100, costShare = 0.3, duration = 2.53, impactSeconds = 0.735, pose = {asset="/HuaShira/Characters/Monster/MadDocter/Anim/MadDoctors_HeavyAttack.MadDoctors_HeavyAttack", start=0.455, impact=0.735, finish=0.995}, shieldImpact = "contact", hitWindows = {0.7348,0.8280,0.8733,1.0087} },
      { name = "远程戳吸血2", kind = "special", mult = 0.5, pressure = 0.5, weight = 100, costShare = 0.3, duration = 2.47, impactSeconds = 0.859, pose = {asset="/HuaShira/Characters/Monster/MadDocter/Anim/MadDoctors_MiddleAttack.MadDoctors_MiddleAttack", start=0.579, impact=0.859, finish=1.119}, shieldImpact = "contact", hitWindows = {0.8588,1.0088}, contactRecovery = {share=0.04, effect="/PBZCombatAsset/ActorData/Mobs/058_MadDoctor/GameplayEffects/GE_MadDoctor_HealSelf.GE_MadDoctor_HealSelf_C"} },
      { name = "地牢困阵", kind = "special", mult = 0.5, pressure = 0.5, weight = 100, costShare = 0.4, duration = 3.67, impactSeconds = 1.502, pose = {asset="/HuaShira/Characters/Monster/MadDocter/Anim/MadDoctors_Skill_03.MadDoctors_Skill_03", start=1.222, impact=1.502, finish=1.762}, hitWindows = {1.5022,2.0465}, contactRecovery = {share=0.04, effect="/PBZCombatAsset/ActorData/Mobs/058_MadDoctor/GameplayEffects/GE_MadDoctor_HealSelf.GE_MadDoctor_HealSelf_C"} },
    },
  },
  ["059_DuYan"] = {
    name = "独眼弓客",
    actors = { "BP_Monster_DuYanBoss_C" },
    capsules = {
      ["BP_Monster_DuYanBoss_C"] = {radius=42, height=125},
    },
    codexIcons = {
      ["BP_Monster_DuYanBoss_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_DuYanBoss_w.T_BP_Monster_DuYanBoss_w",
    },
    hpBase = 8000,
    qiBase = 2000.0,
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/Monster/ArrowMan/SkinParts/ArrowManDuYan/ArrowManDuYan_Body.ArrowManDuYan_Body",
    idlePose = "/HuaShira/Characters/Monster/ArrowMan/Animation/ArrowMan_DuYan/ArrowMan_DuYan_Battle_Idle.ArrowMan_DuYan_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/Monster/ArrowMan/Weapon/ArrowMan_DuYan_Sword.ArrowMan_DuYan_Sword", parent="body", socket="weapon_r_Socket", scale3D={ X=1.3, Y=1.3, Z=1.3 } },
        { name="DuYan_Bow_Back_Socket", asset="/HuaShira/Characters/Monster/ArrowMan/Weapon/ArrowMan_DuYan_Bow.ArrowMan_DuYan_Bow", parent="body", socket="DuYan_Bow_Back_Socket" },
      },
    },
    displayParts = {
      { name="CA_ArrowManDuYan_Cloth02", asset="/HuaShira/Characters/Monster/ArrowMan/SkinParts/ArrowManDuYan/CA_ArrowManDuYan_Cloth02.CA_ArrowManDuYan_Cloth02", parent="body", cloth=true },
      { name="CA_ArrowManDuYan_Hair01", asset="/HuaShira/Characters/Monster/ArrowMan/SkinParts/ArrowManDuYan/CA_ArrowManDuYan_Hair01.CA_ArrowManDuYan_Hair01", parent="body", cloth=true },
      { name="CA_ArrowManDuYan_Cloth01", asset="/HuaShira/Characters/Monster/ArrowMan/SkinParts/ArrowManDuYan/CA_ArrowManDuYan_Cloth01.CA_ArrowManDuYan_Cloth01", parent="body", cloth=true },
    },
    moves = {
      { name = "直接凹投技", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 3.37, impactSeconds = 1.058, pose = {asset="/HuaShira/Characters/Monster/ArrowMan/Animation/ArrowMan_DuYan/ArrowMan_DuYan_GEx_01_Miss.ArrowMan_DuYan_GEx_01_Miss", start=0.778, impact=1.058, finish=1.318}, shieldImpact = "contact", hitWindows = {1.0581,1.2227} },
      { name = "换边", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 3.63, impactSeconds = 0.944, pose = {asset="/HuaShira/Characters/Monster/ArrowMan/Animation/ArrowMan_DuYan/ArrowMan_DuYan_SpecialAttack_03_B.ArrowMan_DuYan_SpecialAttack_03_B", start=0.664, impact=0.944, finish=1.204}, shieldImpact = "contact", hitWindows = {0.9443,1.1541} },
      { name = "激光2连", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 4.1, impactSeconds = 1.034, pose = {asset="/HuaShira/Characters/Monster/ArrowMan/Animation/ArrowMan_Normal/ArrowMan_Normal_Attack_05.ArrowMan_Normal_Attack_05", start=0.754, impact=1.034, finish=1.294}, hitWindows = {1.0338,1.1505,2.3529,2.6452} },
      { name = "弓背弹出", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 5.6, impactSeconds = 0.903, pose = {asset="/HuaShira/Characters/Monster/ArrowMan/Animation/ArrowMan_DuYan/ArrowMan_DuYan_Attack_02_B.ArrowMan_DuYan_Attack_02_B", start=0.623, impact=0.903, finish=1.163}, shieldImpact = "contact", hitWindows = {0.9034,1.0089,2.5166,2.8665,2.9364,3.2863} },
    },
  },
  ["060_GuiChai_Yellow"] = {
    name = "鬼差高手：斩骑 / 鬼差高手：勾魂",
    actors = { "BP_Monster_GuiChai_Yellow_Base_C", "BP_Monster_GuiChai_Yellow_MoDao_C", "BP_Monster_GuiChai_Yellow_MoDao_LengTu_C", "BP_Monster_GuiChai_Yellow_ShuangGou_C", "BP_Monster_GuiFengKe_C" },
    capsules = {
      ["BP_Monster_GuiChai_Yellow_Base_C"] = {radius=42, height=120},
      ["BP_Monster_GuiChai_Yellow_MoDao_C"] = {radius=42, height=120},
      ["BP_Monster_GuiChai_Yellow_MoDao_LengTu_C"] = {radius=42, height=120},
      ["BP_Monster_GuiChai_Yellow_ShuangGou_C"] = {radius=42, height=120},
      ["BP_Monster_GuiFengKe_C"] = {radius=42, height=120},
    },
    armorWear = {
      ["BP_Monster_GuiChai_Yellow_MoDao_C"] = {contact=3},
      ["BP_Monster_GuiChai_Yellow_MoDao_LengTu_C"] = {contact=3},
      ["BP_Monster_GuiChai_Yellow_ShuangGou_C"] = {contact=0.3},
      ["BP_Monster_GuiFengKe_C"] = {contact=3},
    },
    lightningResistances = {
      ["BP_Monster_GuiChai_Yellow_MoDao_C"] = {damage=0.3},
      ["BP_Monster_GuiChai_Yellow_MoDao_LengTu_C"] = {damage=0.3},
      ["BP_Monster_GuiChai_Yellow_ShuangGou_C"] = {damage=0.3},
      ["BP_Monster_GuiFengKe_C"] = {damage=0.3},
    },
    codexNames = {
      ["BP_Monster_GuiChai_Yellow_MoDao_C"] = "鬼差高手：斩骑",
      ["BP_Monster_GuiChai_Yellow_ShuangGou_C"] = "鬼差高手：勾魂",
    },
    codexIcons = {
      ["BP_Monster_GuiChai_Yellow_MoDao_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_GuiChai_Yellow_MoDao_w.T_BP_Monster_GuiChai_Yellow_MoDao_w",
      ["BP_Monster_GuiChai_Yellow_ShuangGou_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_GuiChai_Yellow_ShuangGou_w.T_BP_Monster_GuiChai_Yellow_ShuangGou_w",
    },
    hpBase = 10000,
    variantHp = {
      ["BP_Monster_GuiChai_Yellow_MoDao_LengTu_C"] = 4500.0,
      ["BP_Monster_GuiFengKe_C"] = 500.0,
    },
    qiBase = 2400.0,
    variantQi = {
      ["BP_Monster_GuiChai_Yellow_Base_C"] = 0,
      ["BP_Monster_GuiChai_Yellow_MoDao_LengTu_C"] = 1200.0,
      ["BP_Monster_GuiFengKe_C"] = 500.0,
    },
    pressureBase = 120.0,
    variantPressure = {
      ["BP_Monster_GuiChai_Yellow_Base_C"] = 0,
      ["BP_Monster_GuiChai_Yellow_MoDao_LengTu_C"] = 70.0,
      ["BP_Monster_GuiChai_Yellow_ShuangGou_C"] = 100.0,
      ["BP_Monster_GuiFengKe_C"] = 100.0,
    },
    attackBase = 120.0,
    variantAttack = {
      ["BP_Monster_GuiChai_Yellow_Base_C"] = 0,
      ["BP_Monster_GuiChai_Yellow_MoDao_LengTu_C"] = 70.0,
      ["BP_Monster_GuiChai_Yellow_ShuangGou_C"] = 100.0,
      ["BP_Monster_GuiFengKe_C"] = 100.0,
    },
    inflictionBase = 1200.0,
    variantInfliction = {
      ["BP_Monster_GuiChai_Yellow_Base_C"] = 0,
      ["BP_Monster_GuiFengKe_C"] = 100.0,
    },
    displayAsset = "/HuaShira/Characters/Monster/GuiChai_Yellow/SkinParts/GuiChaiYellow_Body1.GuiChaiYellow_Body1",
    idlePose = "/HuaShira/Characters/Monster/GuiChai_Yellow/Anim/GuiChai_Yellow_Battle_Idle.GuiChai_Yellow_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/Monster/GuiChai_Yellow/Weapon/GuiChai_Yellow_Weapon_MoDao.GuiChai_Yellow_Weapon_MoDao", parent="body", socket="weapon_r_Socket", scale3D={ X=1.2, Y=1.2, Z=1.2 } },
      },
      {
        { name="weapon_r", asset="/HuaShira/Characters/Monster/GuiChai_Yellow/Weapon/GuiChai_Yellow_Weapon_ShuangGou.GuiChai_Yellow_Weapon_ShuangGou", parent="body", socket="weapon_r" },
        { name="weapon_l", asset="/HuaShira/Characters/Monster/GuiChai_Yellow/Weapon/GuiChai_Yellow_Weapon_ShuangGou.GuiChai_Yellow_Weapon_ShuangGou", parent="body", socket="weapon_l" },
      },
      {
        { name="weapon_r", asset="/HuaShira/Characters/Monster/GuiChai_Yellow/Weapon/GuiChai_Yellow_Weapon_MoDao.GuiChai_Yellow_Weapon_MoDao", parent="body", socket="weapon_r", scale3D={ X=1.2, Y=1.2, Z=1.2 } },
      },
    },
    weaponSet = 1,
    variantWeaponSet = {
      ["BP_Monster_GuiChai_Yellow_ShuangGou_C"] = 2,
      ["BP_Monster_GuiFengKe_C"] = 3,
    },
    displayParts = {
      { name="meshcloth", asset="/HuaShira/Characters/Monster/GuiChai_Yellow/SkinParts/GuiChaiYellow_Cloth_001.GuiChaiYellow_Cloth_001", parent="body" },
      { name="meshhead", asset="/HuaShira/Characters/Monster/GuiChai_Yellow/SkinParts/GuiChaiYellow_Head1.GuiChaiYellow_Head1", parent="body" },
    },
    variants = {
      ["BP_Monster_GuiChai_Yellow_MoDao_C"] = {
        idlePose = "/HuaShira/Characters/Monster/GuiChai_Yellow/Anim_MoDao/Locomotion/GuiChai_MoDao_Battle_Idle.GuiChai_MoDao_Battle_Idle",
        moves = {
          { name = "红眼二连", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 4.37, impactSeconds = 1.654, pose = {asset="/HuaShira/Characters/Monster/GuiChai_Yellow/Anim_MoDao/GuiChai_MoDao_SpecialAttack_03.GuiChai_MoDao_SpecialAttack_03", start=1.374, impact=1.654, finish=1.914}, shieldImpact = "contact", hitWindows = {1.6544,1.7558,2.3344,2.4410} },
          { name = "蓝眼重下劈", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.5, duration = 3.17, impactSeconds = 0.886, pose = {asset="/HuaShira/Characters/Monster/GuiChai_Yellow/Anim_MoDao/GuiChai_MoDao_Attack_03.GuiChai_MoDao_Attack_03", start=3.806, impact=4.086, finish=4.346}, shieldImpact = "contact", hitWindows = {0.8860,0.9779} },
          { name = "蓝眼四连", kind = "normal", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0, duration = 4.67, impactSeconds = 0.494, pose = {asset="/HuaShira/Characters/Monster/GuiChai_Yellow/Anim_MoDao/GuiChai_MoDao_Attack_01.GuiChai_MoDao_Attack_01", start=0.214, impact=0.494, finish=0.754}, shieldImpact = "contact", hitWindows = {0.4943,0.6108,0.9661,1.1161,1.3766,1.5266,2.4556,2.6056} },
          { name = "蓝眼空转", kind = "normal", mult = 0.6, pressure = 0.6, weight = 100, costShare = 0, duration = 3.98, impactSeconds = 0.91, pose = {asset="/HuaShira/Characters/Monster/GuiChai_Yellow/Anim_MoDao/GuiChai_MoDao_Skill_01_B.GuiChai_MoDao_Skill_01_B", start=0.630, impact=0.910, finish=1.170}, shieldImpact = "contact", hitWindows = {0.9102,1.0116,1.5328,1.6394} },
        },
      },
      ["BP_Monster_GuiChai_Yellow_ShuangGou_C"] = {
        idlePose = "/HuaShira/Characters/Monster/GuiChai_Yellow/Anim/GuiChai_Yellow_Battle_Idle.GuiChai_Yellow_Battle_Idle",
        moves = {
          { name = "转身砍", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 2.43, impactSeconds = 0.536, pose = {asset="/HuaShira/Characters/Monster/GuiChai_Yellow/Anim/GuiChai_Yellow_AA.GuiChai_Yellow_AA", start=0.256, impact=0.536, finish=0.796}, shieldImpact = "contact", hitWindows = {0.5356,0.6409} },
          { name = "蛙蹬腿", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 2.45, impactSeconds = 0.631, pose = {asset="/HuaShira/Characters/Monster/GuiChai_Yellow/Anim/GuiChai_Yellow_SpecialAttack_03_B.GuiChai_Yellow_SpecialAttack_03_B", start=0.801, impact=1.081, finish=1.341}, shieldImpact = "contact", hitWindows = {0.6311,0.6811} },
          { name = "特殊攻击-横扫回拉", kind = "special", mult = 1.0, pressure = 1.2, weight = 100, costShare = 0.3, duration = 3.47, impactSeconds = 1.164, pose = {asset="/HuaShira/Characters/Monster/GuiChai_Yellow/Anim/GuiChai_Yellow_BBB.GuiChai_Yellow_BBB", start=0.884, impact=1.164, finish=1.424}, shieldImpact = "contact", hitWindows = {1.1643,1.2751,1.7343,1.8143,2.0374,2.1174} },
          { name = "近身左闪避攻击", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 3.57, impactSeconds = 1.524, pose = {asset="/HuaShira/Characters/Monster/GuiChai_Yellow/Anim/GuiChai_Yellow_SpecialAttack_07.GuiChai_Yellow_SpecialAttack_07", start=1.244, impact=1.524, finish=1.784}, shieldImpact = "contact", hitWindows = {1.5242,1.6302} },
        },
      },
    },
    moves = {
      { name = "转身砍", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 2.43, impactSeconds = 0.536, pose = {asset="/HuaShira/Characters/Monster/GuiChai_Yellow/Anim/GuiChai_Yellow_AA.GuiChai_Yellow_AA", start=0.256, impact=0.536, finish=0.796}, shieldImpact = "contact", hitWindows = {0.5356,0.6409} },
      { name = "蛙蹬腿", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 2.45, impactSeconds = 0.631, pose = {asset="/HuaShira/Characters/Monster/GuiChai_Yellow/Anim/GuiChai_Yellow_SpecialAttack_03_B.GuiChai_Yellow_SpecialAttack_03_B", start=0.801, impact=1.081, finish=1.341}, shieldImpact = "contact", hitWindows = {0.6311,0.6811} },
      { name = "蓝眼重下劈", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.5, duration = 3.17, impactSeconds = 0.886, pose = {asset="/HuaShira/Characters/Monster/GuiChai_Yellow/Anim_MoDao/GuiChai_MoDao_Attack_03.GuiChai_MoDao_Attack_03", start=3.806, impact=4.086, finish=4.346}, shieldImpact = "contact", hitWindows = {0.8860,0.9779} },
      { name = "特殊攻击-横扫回拉", kind = "special", mult = 1.0, pressure = 1.2, weight = 100, costShare = 0.3, duration = 3.47, impactSeconds = 1.164, pose = {asset="/HuaShira/Characters/Monster/GuiChai_Yellow/Anim/GuiChai_Yellow_BBB.GuiChai_Yellow_BBB", start=0.884, impact=1.164, finish=1.424}, shieldImpact = "contact", hitWindows = {1.1643,1.2751,1.7343,1.8143,2.0374,2.1174} },
    },
  },
  ["061_GuWanYue"] = {
    name = "女妖骨婉约",
    actors = { "BP_Monster_GuWanYue_C" },
    capsules = {
      ["BP_Monster_GuWanYue_C"] = {radius=48, height=110},
    },
    armorWear = {
      ["BP_Monster_GuWanYue_C"] = {contact=0.3},
    },
    bloodResistances = {
      ["BP_Monster_GuWanYue_C"] = {small=1, burst=1, damage=1},
    },
    frostResistances = {
      ["BP_Monster_GuWanYue_C"] = {ice=1, duration=1},
    },
    lightningResistances = {
      ["BP_Monster_GuWanYue_C"] = {damage=1},
    },
    poisonResistances = {
      ["BP_Monster_GuWanYue_C"] = {damage=1, buildup=1},
    },
    codexIcons = {
      ["BP_Monster_GuWanYue_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_GuWanYue_w.T_BP_Monster_GuWanYue_w",
    },
    hpBase = 7000,
    qiBase = 2400.0,
    pressureBase = 100.0,
    attackBase = 120.0,
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/EliteMonster/GuWanYue/SkinParts/GuWanYue_Body.GuWanYue_Body",
    idlePose = "/HuaShira/Characters/EliteMonster/GuWanYue/Anim/GuWanYue_Battle_Idle.GuWanYue_Battle_Idle",
    displayParts = {
      { name="CA_GuWanYue_Cloth02", asset="/HuaShira/Characters/EliteMonster/GuWanYue/SkinParts/Cloth/CA_SM_GuWanYue_Cloth_02.CA_SM_GuWanYue_Cloth_02", parent="body", cloth=true },
      { name="CA_GuWanYue_Hair01", asset="/HuaShira/Characters/EliteMonster/GuWanYue/SkinParts/Cloth/CA_SM_GuWanYue_Hair.CA_SM_GuWanYue_Hair", parent="body", cloth=true },
      { name="CA_GuWanYue_Cloth01", asset="/HuaShira/Characters/EliteMonster/GuWanYue/SkinParts/Cloth/CA_SM_GuWanYue_Cloth_01.CA_SM_GuWanYue_Cloth_01", parent="body", cloth=true },
    },
    moves = {
      { name = "普攻来一下", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 4.17, impactSeconds = 1.332, pose = {asset="/HuaShira/Characters/EliteMonster/GuWanYue/Anim/GuWanYue_Battle_Attack_01.GuWanYue_Battle_Attack_01", start=1.052, impact=1.332, finish=1.592}, shieldImpact = "contact", hitWindows = {1.3319,1.4319,2.1222,2.2222,2.4058,2.5058} },
      { name = "踢远离", kind = "special", mult = 1.0, pressure = 1.5, weight = 200, costShare = 0.4, duration = 3.25, impactSeconds = 1.035, pose = {asset="/HuaShira/Characters/EliteMonster/GuWanYue/Anim/GuWanYue_Battle_Attack_03_A.GuWanYue_Battle_Attack_03_A", start=0.755, impact=1.035, finish=1.295}, shieldImpact = "contact", hitWindows = {1.0345,1.1345} },
      { name = "2练袖子连段", kind = "special", mult = 0.6, pressure = 0.6, weight = 100, costShare = 0.2, duration = 2.92, impactSeconds = 0.555, pose = {asset="/HuaShira/Characters/EliteMonster/GuWanYue/Anim/GuWanYue_Battle_SpecialAttack_04_C.GuWanYue_Battle_SpecialAttack_04_C", start=0.275, impact=0.555, finish=0.815}, shieldImpact = "contact", hitWindows = {0.5547,0.6547,0.7560,0.8560} },
      { name = "袖子小连招", kind = "special", mult = 0.5, pressure = 0.5, weight = 100, costShare = 0.3, duration = 4.5, impactSeconds = 0.882, pose = {asset="/HuaShira/Characters/EliteMonster/GuWanYue/Anim/GuWanYue_Battle_SpecialAttack_03_A.GuWanYue_Battle_SpecialAttack_03_A", start=0.602, impact=0.882, finish=1.142}, shieldImpact = "contact", hitWindows = {0.8823,0.9823,1.0986,1.1986,1.7900,1.8900,2.3561,2.4561} },
    },
  },
  ["062_MuXiaoKui"] = {
    name = "组织少主：沐小葵",
    actors = { "BP_Monster_MuXiaoKui_C" },
    capsules = {
      ["BP_Monster_MuXiaoKui_C"] = {radius=45, height=100},
    },
    armorWear = {
      ["BP_Monster_MuXiaoKui_C"] = {contact=0.3},
    },
    codexIcons = {
      ["BP_Monster_MuXiaoKui_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_MuXiaoKui_w.T_BP_Monster_MuXiaoKui_w",
    },
    hpBase = 9000,
    qiBase = 2400.0,
    pressureBase = 100.0,
    attackBase = 120.0,
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/EliteBoss/MuXiaoKui/skinParts/MuXiaoKui_Body.MuXiaoKui_Body",
    idlePose = "/HuaShira/Characters/EliteBoss/MuXiaoKui/Anim/MuXiaoKui_Battle_Idle.MuXiaoKui_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r", asset="/HuaShira/Characters/EliteBoss/MuXiaoKui/Weapon/MuXiaoKui_Weapon_LongSword.MuXiaoKui_Weapon_LongSword", parent="body", socket="weapon_r", scale3D={ X=1.2, Y=1.2, Z=1.2 } },
        { name="Pt_SwordScabbard_Waist", asset="/HuaShira/Characters/EliteBoss/MuXiaoKui/Weapon/MuXiaoKui_Weapon_LongSword_Scabard.MuXiaoKui_Weapon_LongSword_Scabard", parent="body", socket="Pt_SwordScabbard_Waist" },
      },
    },
    displayParts = {
      { name="meshhead", asset="/HuaShira/Characters/EliteBoss/MuXiaoKui/skinParts/MuXiaoKui_Head.MuXiaoKui_Head", parent="body" },
      { name="CA_Cloth02", asset="/HuaShira/Characters/EliteBoss/MuXiaoKui/skinParts/Cloth/CA_MuXiaoKui_cloth02.CA_MuXiaoKui_cloth02", parent="body", cloth=true },
      { name="CA_Cloth01", asset="/HuaShira/Characters/EliteBoss/MuXiaoKui/skinParts/Cloth/CA_MuXiaoKui_cloth.CA_MuXiaoKui_cloth", parent="body", cloth=true },
    },
    moves = {
      { name = "黑光换边发波", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 5.17, impactSeconds = 1.04, pose = {asset="/HuaShira/Characters/EliteBoss/MuXiaoKui/Anim/MuXiaoKui_DoubleSword_SpecialAttack_05.MuXiaoKui_DoubleSword_SpecialAttack_05", start=0.760, impact=1.040, finish=1.300}, shieldImpact = "contact", hitWindows = {1.0397,1.5189,1.9477,2.2761,2.5394,2.8679} },
      { name = "突进前刺", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.5, duration = 3.97, impactSeconds = 2.319, pose = {asset="/HuaShira/Characters/EliteBoss/MuXiaoKui/Anim/MuXiaoKui_SpecialAttack_01.MuXiaoKui_SpecialAttack_01", start=2.039, impact=2.319, finish=2.579}, shieldImpact = "contact", hitWindows = {2.3185,2.4120} },
      { name = "技能-高跳下劈（黑光", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.5, duration = 6.17, impactSeconds = 2.642, pose = {asset="/HuaShira/Characters/EliteBoss/MuXiaoKui/Anim/MuXiaoKui_DoubleSword_SpecialAttack_04.MuXiaoKui_DoubleSword_SpecialAttack_04", start=2.362, impact=2.642, finish=2.902}, shieldImpact = "contact", hitWindows = {2.6416,2.7867} },
      { name = "黑光二连刺", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 6.83, impactSeconds = 1.159, pose = {asset="/HuaShira/Characters/EliteBoss/MuXiaoKui/Anim/MuXiaoKui_DoubleSword_SpecialAttack_01.MuXiaoKui_DoubleSword_SpecialAttack_01", start=0.879, impact=1.159, finish=1.419}, shieldImpact = "contact", hitWindows = {1.1585,1.3332,3.5897,3.7644} },
    },
  },
  ["063_ChiLian_P1"] = {
    name = "双蛇夫人：白赤练",
    actors = { "BP_Monster_ChiLian_C", "BP_Monster_ChiLian_Snake_Base_C", "BP_Monster_ChiLian_Snake_GroundHit_C", "BP_Monster_ChiLian_Snake_SneakAttack_C", "BP_Monster_ChiLian_Snake_Sweep_C" },
    capsules = {
      ["BP_Monster_ChiLian_C"] = {radius=55, height=140},
    },
    armorWear = {
      ["BP_Monster_ChiLian_C"] = {contact=0.3},
    },
    bloodResistances = {
      ["BP_Monster_ChiLian_C"] = {small=-0.16, burst=-0.16},
    },
    frostResistances = {
      ["BP_Monster_ChiLian_C"] = {ice=-0.16, duration=-0.16},
    },
    lightningResistances = {
      ["BP_Monster_ChiLian_C"] = {damage=0.3},
    },
    codexIcons = {
      ["BP_Monster_ChiLian_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_ChiLian_w.T_BP_Monster_ChiLian_w",
    },
    hpBase = 8000,
    qiBase = 2400.0,
    variantQi = {
      ["BP_Monster_ChiLian_Snake_Base_C"] = 0,
      ["BP_Monster_ChiLian_Snake_GroundHit_C"] = 0,
      ["BP_Monster_ChiLian_Snake_SneakAttack_C"] = 0,
      ["BP_Monster_ChiLian_Snake_Sweep_C"] = 0,
    },
    pressureBase = 100.0,
    variantPressure = {
      ["BP_Monster_ChiLian_Snake_Base_C"] = 0,
      ["BP_Monster_ChiLian_Snake_GroundHit_C"] = 0,
      ["BP_Monster_ChiLian_Snake_SneakAttack_C"] = 0,
      ["BP_Monster_ChiLian_Snake_Sweep_C"] = 0,
    },
    attackBase = 100.0,
    variantAttack = {
      ["BP_Monster_ChiLian_Snake_Base_C"] = 0,
      ["BP_Monster_ChiLian_Snake_GroundHit_C"] = 0,
      ["BP_Monster_ChiLian_Snake_SneakAttack_C"] = 0,
      ["BP_Monster_ChiLian_Snake_Sweep_C"] = 0,
    },
    inflictionBase = 1200.0,
    variantInfliction = {
      ["BP_Monster_ChiLian_Snake_Base_C"] = 0,
      ["BP_Monster_ChiLian_Snake_GroundHit_C"] = 0,
      ["BP_Monster_ChiLian_Snake_SneakAttack_C"] = 0,
      ["BP_Monster_ChiLian_Snake_Sweep_C"] = 0,
    },
    displayAsset = "/HuaShira/Characters/EliteBoss/ChiLian/SkinParts/ChiLian_Body.ChiLian_Body",
    idlePose = "/HuaShira/Characters/EliteBoss/ChiLian/Anim/ChiLian_Battle_Idle.ChiLian_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r", asset="/HuaShira/Characters/EliteBoss/ChiLian/Weapon/ChiLian_SnakeBlade_Long.ChiLian_SnakeBlade_Long", parent="body", socket="weapon_r" },
        { name="weapon_l", asset="/HuaShira/Characters/EliteBoss/ChiLian/Weapon/ChiLian_SnakeBlade_Short.ChiLian_SnakeBlade_Short", parent="body", socket="weapon_l" },
      },
    },
    displayParts = {
      { name="Cloth02", asset="/HuaShira/Characters/EliteBoss/ChiLian/SkinParts/CA_ChiLian_Cloth_02.CA_ChiLian_Cloth_02", parent="body", cloth=true },
      { name="Hair01", asset="/HuaShira/Characters/EliteBoss/ChiLian/SkinParts/CA_ChiLian_Hair01.CA_ChiLian_Hair01", parent="body", cloth=true },
      { name="meshhead", asset="/HuaShira/Characters/EliteBoss/ChiLian/SkinParts/ChiLian_Head.ChiLian_Head", parent="body" },
      { name="Cloth01", asset="/HuaShira/Characters/EliteBoss/ChiLian/SkinParts/CA_ChiLian_Cloth_01.CA_ChiLian_Cloth_01", parent="body", cloth=true },
    },
    moves = {
      { name = "后跳出蛇", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 1.47, impactSeconds = 0.347, pose = {asset="/HuaShira/Characters/EliteBoss/ChiLian/Anim/ChiLian_SpecialAttack_02.ChiLian_SpecialAttack_02", start=3.367, impact=3.647, finish=3.907}, hitWindows = {0.3468,0.4288} },
      { name = "二连大摆钟", kind = "special", mult = 0.8, pressure = 0.8, weight = 150, costShare = 0.3, duration = 3.42, impactSeconds = 0.893, pose = {asset="/HuaShira/Characters/EliteBoss/ChiLian/Anim/ChiLian_Skill_06_A.ChiLian_Skill_06_A", start=0.613, impact=0.893, finish=1.153}, shieldImpact = "contact", hitWindows = {0.8929,1.0196,1.8151,1.9327} },
      { name = "转转转拉开", kind = "special", mult = 0.5, pressure = 0.5, weight = 150, costShare = 0.2, duration = 4.43, impactSeconds = 0.831, pose = {asset="/HuaShira/Characters/EliteBoss/ChiLian/Anim/ChiLian_SpecialAttack_04.ChiLian_SpecialAttack_04", start=0.551, impact=0.831, finish=1.091}, shieldImpact = "contact", hitWindows = {0.8306,0.9304,1.1073,1.2072,1.4122,2.0122,2.3920,2.4767} },
      { name = "突刺攻击", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.5, duration = 3.57, impactSeconds = 2.058, pose = {asset="/HuaShira/Characters/EliteBoss/ChiLian/Anim/ChiLian_SpecialAttack_06.ChiLian_SpecialAttack_06", start=1.778, impact=2.058, finish=2.318}, shieldImpact = "contact", hitWindows = {2.0583,2.1595} },
    },
  },
  ["064_MuXiaoKui_P2"] = {
    name = "沐小葵：铁玉女王",
    actors = { "BP_Monster_MuXiaoKui_P2_C" },
    capsules = {
      ["BP_Monster_MuXiaoKui_P2_C"] = {radius=45, height=100},
    },
    armorWear = {
      ["BP_Monster_MuXiaoKui_P2_C"] = {contact=0.3},
    },
    codexIcons = {
      ["BP_Monster_MuXiaoKui_P2_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_MuXiaoKui_P2_w.T_BP_Monster_MuXiaoKui_P2_w",
    },
    hpBase = 12000,
    qiBase = 2400.0,
    pressureBase = 130.0,
    attackBase = 120.0,
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/EliteBoss/MuXiaoKui_P2/skinParts/MuXiaoKui_P2_Body.MuXiaoKui_P2_Body",
    idlePose = "/HuaShira/Characters/EliteBoss/MuXiaoKui_P2/Anim/MuXiaoKui_P2_Battle_Idle.MuXiaoKui_P2_Battle_Idle",
    weaponSets = {
      {
        { name="Pt_Sword_Waist", asset="/HuaShira/Characters/EliteBoss/MuXiaoKui/Weapon/MuXiaoKui_Weapon_LongSword.MuXiaoKui_Weapon_LongSword", parent="body", socket="Pt_Sword_Waist", scale3D={ X=1.2, Y=1.2, Z=1.2 } },
        { name="Pt_SwordScabbard_Waist", asset="/HuaShira/Characters/EliteBoss/MuXiaoKui/Weapon/MuXiaoKui_Weapon_LongSword_Scabard.MuXiaoKui_Weapon_LongSword_Scabard", parent="body", socket="Pt_SwordScabbard_Waist" },
      },
    },
    displayParts = {
      { name="meshhead", asset="/HuaShira/Characters/EliteBoss/MuXiaoKui/skinParts/MuXiaoKui_Head.MuXiaoKui_Head", parent="body" },
      { name="CA_MuXiaoKui_P2_skirt", asset="/HuaShira/Characters/EliteBoss/MuXiaoKui_P2/skinParts/Cloth/CA_MuXiaoKui_P2_skirt.CA_MuXiaoKui_P2_skirt", parent="body", cloth=true },
    },
    moves = {
      { name = "回身左推掌", kind = "normal", mult = 1.0, pressure = 2, weight = 100, costShare = 0, duration = 2.98, impactSeconds = 1.239, pose = {asset="/HuaShira/Characters/EliteBoss/MuXiaoKui_P2/Anim/MuXiaoKui_P2_SpecialAttack_02_A.MuXiaoKui_P2_SpecialAttack_02_A", start=0.959, impact=1.239, finish=1.499}, shieldImpact = "contact", hitWindows = {1.2388,1.3672} },
      { name = "特殊攻击-右正蹬", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.5, duration = 2.75, impactSeconds = 0.788, pose = {asset="/HuaShira/Characters/EliteBoss/MuXiaoKui_P2/Anim/MuXiaoKui_P2_SpecialAttack_01_B.MuXiaoKui_P2_SpecialAttack_01_B", start=0.508, impact=0.788, finish=1.048}, shieldImpact = "contact", hitWindows = {0.7879,0.8333} },
      { name = "下砸(黑光", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.5, duration = 2.87, impactSeconds = 1.01, pose = {asset="/HuaShira/Characters/EliteBoss/MuXiaoKui_P2/Anim/MuXiaoKui_P2_SpecialAttack_03.MuXiaoKui_P2_SpecialAttack_03", start=0.730, impact=1.010, finish=1.270}, shieldImpact = "contact", hitWindows = {1.0096,1.0429} },
      { name = "特殊攻击-左推掌", kind = "special", mult = 1.0, pressure = 2, weight = 100, costShare = 0.3, duration = 3.45, impactSeconds = 0.768, pose = {asset="/HuaShira/Characters/EliteBoss/MuXiaoKui_P2/Anim/MuXiaoKui_P2_SpecialAttack_01_C.MuXiaoKui_P2_SpecialAttack_01_C", start=0.488, impact=0.768, finish=1.028}, shieldImpact = "contact", hitWindows = {0.7680,0.9583} },
    },
  },
  ["065_ChiLian_P2"] = {
    name = "白赤练：献祭之蛇",
    actors = { "BP_Monster_ChiLian_P2_C" },
    capsules = {
      ["BP_Monster_ChiLian_P2_C"] = {radius=80, height=150},
    },
    bloodResistances = {
      ["BP_Monster_ChiLian_P2_C"] = {small=-0.16, burst=-0.16},
    },
    frostResistances = {
      ["BP_Monster_ChiLian_P2_C"] = {ice=-0.16, duration=-0.16},
    },
    lightningResistances = {
      ["BP_Monster_ChiLian_P2_C"] = {damage=0.3},
    },
    codexIcons = {
      ["BP_Monster_ChiLian_P2_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_ChiLian_P2_w.T_BP_Monster_ChiLian_P2_w",
    },
    hpBase = 9000,
    qiBase = 2400.0,
    pressureBase = 100.0,
    attackBase = 120.0,
    displayAsset = "/HuaShira/Characters/EliteBoss/ChiLian_P2/SkinParts/ChiLian_P2_Body.ChiLian_P2_Body",
    displayFitFraction = 0.4,
    idlePose = "/HuaShira/Characters/EliteBoss/ChiLian_P2/Anim/ChiLian_P2_Battle_Idle.ChiLian_P2_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r", asset="/HuaShira/Characters/EliteBoss/ChiLian/Weapon/ChiLian_SnakeBlade_Long.ChiLian_SnakeBlade_Long", parent="body", socket="weapon_r", scale3D={ X=1.4, Y=1.4, Z=1.4 } },
        { name="weapon_l", asset="/HuaShira/Characters/EliteBoss/ChiLian/Weapon/ChiLian_SnakeBlade_Short.ChiLian_SnakeBlade_Short", parent="body", socket="weapon_l", scale3D={ X=1.4, Y=1.4, Z=1.4 } },
      },
    },
    displayParts = {
      { name="meshcloth", asset="/HuaShira/Characters/EliteBoss/ChiLian_P2/SkinParts/ChiLian_P2_Cloth.ChiLian_P2_Cloth", parent="body", materials={ [0]="/Game/PBZContent/Characters/EliteBoss/BaiChiLian_P2/Material/MI_EliteBoss_BaiChiLian_Cloth_P2.MI_EliteBoss_BaiChiLian_Cloth_P2" } },
      { name="meshhead", asset="/HuaShira/Characters/EliteBoss/ChiLian_P2/SkinParts/ChiLian_P2_Head.ChiLian_P2_Head", parent="body" },
      { name="CA_BaiChiLian_P2_Hair", asset="/HuaShira/Characters/EliteBoss/ChiLian_P2/SkinParts/CA_ChiLianP2_Hair01.CA_ChiLianP2_Hair01", parent="body", cloth=true },
      { name="CA_BaiChiLian_P2_Cloth", asset="/HuaShira/Characters/EliteBoss/ChiLian_P2/SkinParts/CA_ChiLian_P2_simulationCloth.CA_ChiLian_P2_simulationCloth", parent="body", cloth=true },
    },
    moves = {
      { name = "快速攻击", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 3.38, impactSeconds = 1.568, pose = {asset="/HuaShira/Characters/EliteBoss/ChiLian_P2/Anim/ChiLian_P2_Battle_SpecialAttack_02.ChiLian_P2_Battle_SpecialAttack_02", start=1.288, impact=1.568, finish=1.828}, shieldImpact = "contact", hitWindows = {1.5683,1.6843,1.9540,2.1294,2.1484,2.3357} },
      { name = "弹弓", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.5, duration = 5.23, impactSeconds = 0.986, pose = {asset="/HuaShira/Characters/EliteBoss/ChiLian_P2/Anim/ChiLian_P2_Attack_02.ChiLian_P2_Attack_02", start=0.706, impact=0.986, finish=1.246}, shieldImpact = "contact", hitWindows = {0.9864,1.0864,2.3100,2.3966,2.8827,2.9831} },
      { name = "下砸召唤蛇", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 7.57, impactSeconds = 0.895, pose = {asset="/HuaShira/Characters/EliteBoss/ChiLian_P2/Anim/ChiLian_P2_Attack_01.ChiLian_P2_Attack_01", start=0.615, impact=0.895, finish=1.155}, shieldImpact = "contact", hitWindows = {0.8947,0.9947,1.8953,2.0878,2.2185,2.4220,3.1341,3.2944,3.3177,3.5048,4.7174,4.8451,5.3101,5.4101,5.4511,5.5511,5.7035,5.8035,5.9975,6.0975} },
      { name = "蓄力陷阱攻击", kind = "special", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0.3, duration = 3.65, impactSeconds = 1.138, pose = {asset="/HuaShira/Characters/EliteBoss/ChiLian_P2/Anim/ChiLian_P2_Battle_SpecialAttack_01.ChiLian_P2_Battle_SpecialAttack_01", start=0.858, impact=1.138, finish=1.398}, shieldImpact = "contact", hitWindows = {1.1379,1.2616,1.3383,1.4620,2.0288,2.1525} },
    },
  },
  ["066_RenTuZi"] = {
    name = "人屠子 / 冰封人屠",
    actors = { "BP_Monster_RenTuZi_C", "BP_Monster_RenTuZi_AutoGolden_C", "BP_Monster_RenTuZi_AutoIron_C", "BP_Monster_RenTuZi_Ice_C" },
    capsules = {
      ["BP_Monster_RenTuZi_AutoGolden_C"] = {radius=75.8747, height=144},
      ["BP_Monster_RenTuZi_AutoIron_C"] = {radius=75.8747, height=144},
      ["BP_Monster_RenTuZi_C"] = {radius=75.8747, height=144},
      ["BP_Monster_RenTuZi_Ice_C"] = {radius=75.8747, height=144},
    },
    armorWear = {
      ["BP_Monster_RenTuZi_AutoGolden_C"] = {contact=0.3},
      ["BP_Monster_RenTuZi_AutoIron_C"] = {contact=0.3},
      ["BP_Monster_RenTuZi_C"] = {contact=0.3},
      ["BP_Monster_RenTuZi_Ice_C"] = {contact=0.3},
    },
    bloodResistances = {
      ["BP_Monster_RenTuZi_AutoGolden_C"] = {small=-0.3},
      ["BP_Monster_RenTuZi_AutoIron_C"] = {small=-0.3},
      ["BP_Monster_RenTuZi_C"] = {small=-0.3},
    },
    frostResistances = {
      ["BP_Monster_RenTuZi_AutoGolden_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_RenTuZi_AutoIron_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_RenTuZi_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_RenTuZi_Ice_C"] = {ice=1, duration=1},
    },
    lightningResistances = {
      ["BP_Monster_RenTuZi_AutoGolden_C"] = {damage=0.3},
      ["BP_Monster_RenTuZi_AutoIron_C"] = {damage=0.3},
      ["BP_Monster_RenTuZi_C"] = {damage=0.3},
      ["BP_Monster_RenTuZi_Ice_C"] = {damage=-0.16},
    },
    poisonResistances = {
      ["BP_Monster_RenTuZi_AutoGolden_C"] = {damage=-0.3, buildup=-0.3},
      ["BP_Monster_RenTuZi_AutoIron_C"] = {damage=-0.3, buildup=-0.3},
      ["BP_Monster_RenTuZi_C"] = {damage=-0.3, buildup=-0.3},
    },
    codexNames = {
      ["BP_Monster_RenTuZi_C"] = "人屠子",
      ["BP_Monster_RenTuZi_Ice_C"] = "冰封人屠",
    },
    codexIcons = {
      ["BP_Monster_RenTuZi_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_RenTuZi_w.T_BP_Monster_RenTuZi_w",
      ["BP_Monster_RenTuZi_Ice_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_RenTuZi_Ice_w.T_BP_Monster_RenTuZi_Ice_w",
    },
    remnantClasses = {
      ["/PBZCombatAsset/ActorData/Mobs/066_RenTuZi/BP_Monster_RenTuZi.BP_Monster_RenTuZi_C"] = "人屠子",
      ["/PBZCombatAsset/ActorData/Mobs/066_RenTuZi/BP_Monster_RenTuZi_Ice.BP_Monster_RenTuZi_Ice_C"] = "冰封人屠",
    },
    trainerRegions = {
      ["BP_Monster_RenTuZi_C"] = "FuJiZhiLin",
      ["BP_Monster_RenTuZi_Ice_C"] = "FuJiZhiLin",
    },
    hpBase = 2500,
    qiBase = 1100.0,
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 1000.0,
    displayAsset = "/HuaShira/Characters/EliteMonster/RenTuZi/RenTuZi.RenTuZi",
    idlePose = "/HuaShira/Characters/EliteMonster/RenTuZi/Anim/RenTuZi_Battle_Idle.RenTuZi_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/EliteMonster/RenTuZi/Weapon/RenTuZi_Weapon_Dao.RenTuZi_Weapon_Dao", parent="body", socket="weapon_r_Socket" },
        { name="weapon_l_Socket", asset="/HuaShira/Characters/EliteMonster/RenTuZi/Weapon/RenTuZi_Weapon_Gou.RenTuZi_Weapon_Gou", parent="body", socket="weapon_l_Socket" },
      },
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/EliteMonster/RenTuZi/Weapon/RenTuZi_Weapon_Dao.RenTuZi_Weapon_Dao", parent="body", socket="weapon_r_Socket", materials={ [0]="/Game/PBZContent/Characters/Monster/RenTuZi_Ice/Material/MI_Monster_RenTuZi_Ice_Weapon.MI_Monster_RenTuZi_Ice_Weapon" } },
        { name="weapon_l_Socket", asset="/HuaShira/Characters/EliteMonster/RenTuZi/Weapon/RenTuZi_Weapon_Gou.RenTuZi_Weapon_Gou", parent="body", socket="weapon_l_Socket", materials={ [0]="/Game/PBZContent/Characters/Monster/RenTuZi_Ice/Material/MI_Monster_RenTuZi_Ice_Weapon.MI_Monster_RenTuZi_Ice_Weapon" } },
      },
    },
    weaponSet = 1,
    variantWeaponSet = {
      ["BP_Monster_RenTuZi_Ice_C"] = 2,
    },
    displayParts = {
      { name="CA_RenTuZi_Hair01", asset="/HuaShira/Characters/EliteMonster/RenTuZi/SkinParts/CA_RenTuZi_Hair01.CA_RenTuZi_Hair01", parent="body", cloth=true },
      { name="meshhead", asset="/HuaShira/Characters/EliteMonster/RenTuZi/SkinParts/RenTuZi_Head.RenTuZi_Head", parent="body" },
      { name="CA_RenTuZi_Cloth01", asset="/HuaShira/Characters/EliteMonster/RenTuZi/SkinParts/CA_RenTuZi_Cloth01.CA_RenTuZi_Cloth01", parent="body", cloth=true },
    },
    moves = {
      { name = "钩子投技", kind = "normal", mult = 1.0, pressure = 1, weight = 200, costShare = 0, duration = 4.83, impactSeconds = 1.86, pose = {asset="/HuaShira/Characters/EliteMonster/RenTuZi/Anim/RenTuZi_GEx_01_Miss.RenTuZi_GEx_01_Miss", start=1.580, impact=1.860, finish=2.120}, shieldImpact = "contact", travelCm = 39.5, hitWindows = {1.8601,2.0687} },
      { name = "右闪跳扑", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.5, duration = 7.83, impactSeconds = 3.689, pose = {asset="/HuaShira/Characters/EliteMonster/RenTuZi/Anim/RenTuZi_SpecialAttack_01.RenTuZi_SpecialAttack_01", start=3.409, impact=3.689, finish=3.949}, shieldImpact = "contact", travelCm = 1078.32, hitWindows = {3.6887,3.8706}, stanceLock = {0.926,4.762} },
      { name = "后撤攻击", kind = "special", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0.4, duration = 4.67, impactSeconds = 2.179, pose = {asset="/HuaShira/Characters/EliteMonster/RenTuZi/Anim/RenTuZi_SpecialAttack_06.RenTuZi_SpecialAttack_06", start=1.899, impact=2.179, finish=2.439}, shieldImpact = "contact", travelCm = 495.94, hitWindows = {2.1793,2.6950} },
      { name = "攻击后翻身", kind = "special", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0.4, duration = 4.93, impactSeconds = 1.005, pose = {asset="/HuaShira/Characters/EliteMonster/RenTuZi/Anim/RenTuZi_SpecialAttack_05.RenTuZi_SpecialAttack_05", start=0.725, impact=1.005, finish=1.265}, shieldImpact = "contact", travelCm = 42.89, hitWindows = {1.0051,1.3460} },
    },
  },
  ["067_MoTian"] = {
    name = "暗魔天堡之主：魔渊 / 金面具黑衣人",
    actors = { "BP_Monster_MoTian_C", "BP_Monster_MoTian_LongZhu_01_C", "BP_Monster_MoTian_LongZhu_02_C", "BP_Monster_MoTian_LongZhu_03_C", "BP_Monster_MoTian_LongZhu_04_C" },
    capsules = {
      ["BP_Monster_MoTian_C"] = {radius=48, height=100},
      ["BP_Monster_MoTian_LongZhu_01_C"] = {radius=48, height=100},
      ["BP_Monster_MoTian_LongZhu_02_C"] = {radius=48, height=100},
      ["BP_Monster_MoTian_LongZhu_03_C"] = {radius=48, height=100},
      ["BP_Monster_MoTian_LongZhu_04_C"] = {radius=48, height=100},
    },
    armorWear = {
      ["BP_Monster_MoTian_C"] = {contact=0.3},
      ["BP_Monster_MoTian_LongZhu_01_C"] = {contact=0.3},
      ["BP_Monster_MoTian_LongZhu_02_C"] = {contact=0.3},
      ["BP_Monster_MoTian_LongZhu_03_C"] = {contact=0.3},
      ["BP_Monster_MoTian_LongZhu_04_C"] = {contact=0.3},
    },
    frostResistances = {
      ["BP_Monster_MoTian_C"] = {ice=1, duration=1},
      ["BP_Monster_MoTian_LongZhu_01_C"] = {ice=1, duration=1},
      ["BP_Monster_MoTian_LongZhu_02_C"] = {ice=1, duration=1},
      ["BP_Monster_MoTian_LongZhu_03_C"] = {ice=1, duration=1},
      ["BP_Monster_MoTian_LongZhu_04_C"] = {duration=1},
    },
    codexNames = {
      ["BP_Monster_MoTian_C"] = "暗魔天堡之主：魔渊",
      ["BP_Monster_MoTian_LongZhu_01_C"] = "金面具黑衣人",
    },
    codexIcons = {
      ["BP_Monster_MoTian_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_MoTian_w.T_BP_Monster_MoTian_w",
      ["BP_Monster_MoTian_LongZhu_01_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_MoTian_LongZhu_01_w.T_BP_Monster_MoTian_LongZhu_01_w",
    },
    hpBase = 12000,
    variantHp = {
      ["BP_Monster_MoTian_LongZhu_01_C"] = 8000.0,
      ["BP_Monster_MoTian_LongZhu_02_C"] = 8000.0,
      ["BP_Monster_MoTian_LongZhu_03_C"] = 8000.0,
      ["BP_Monster_MoTian_LongZhu_04_C"] = 8000.0,
    },
    qiBase = 3000.0,
    variantQi = {
      ["BP_Monster_MoTian_LongZhu_01_C"] = 1500.0,
      ["BP_Monster_MoTian_LongZhu_02_C"] = 2000.0,
      ["BP_Monster_MoTian_LongZhu_03_C"] = 2000.0,
      ["BP_Monster_MoTian_LongZhu_04_C"] = 2000.0,
    },
    pressureBase = 120.0,
    variantPressure = {
      ["BP_Monster_MoTian_LongZhu_01_C"] = 100.0,
      ["BP_Monster_MoTian_LongZhu_02_C"] = 100.0,
      ["BP_Monster_MoTian_LongZhu_03_C"] = 100.0,
      ["BP_Monster_MoTian_LongZhu_04_C"] = 100.0,
    },
    attackBase = 120.0,
    variantAttack = {
      ["BP_Monster_MoTian_LongZhu_01_C"] = 100.0,
      ["BP_Monster_MoTian_LongZhu_02_C"] = 100.0,
      ["BP_Monster_MoTian_LongZhu_03_C"] = 100.0,
      ["BP_Monster_MoTian_LongZhu_04_C"] = 100.0,
    },
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/Hero/MoTian/SkinParts/MoTian_Body.MoTian_Body",
    idlePose = "/HuaShira/Characters/Hero/MoTian/Anim/MoYuan/MoYuan_Battle_Idle.MoYuan_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r", asset="/HuaShira/Characters/Hero/Hero_Hun/Weapon/Hun_HeiMoShang.Hun_HeiMoShang", parent="body", socket="weapon_r" },
      },
    },
    displayParts = {
      { name="meshcloth_00", asset="/HuaShira/Characters/Hero/MoTian/SkinParts/Cloth/SM_MoTian_Hair_skin_02.SM_MoTian_Hair_skin_02", parent="body" },
      { name="meshhead", asset="/HuaShira/Characters/Hero/MoTian/SkinParts/MoTian_Head.MoTian_Head", parent="body" },
    },
    moves = {
      { name = "重横扫", kind = "normal", mult = 1.5, pressure = 1.5, weight = 100, costShare = 0, duration = 2.17, impactSeconds = 0.559, pose = {asset="/HuaShira/Characters/Hero/MoTian/Anim/MoTian_SpecialAttack_03_A.MoTian_SpecialAttack_03_A", start=0.279, impact=0.559, finish=0.819}, shieldImpact = "contact", hitWindows = {0.5595,0.6518} },
      { name = "红眼大柱子", kind = "special", mult = 3.0, pressure = 1, weight = 100, costShare = 0.5, duration = 6.5, impactSeconds = 2.867, pose = {asset="/HuaShira/Characters/Hero/MoTian/Anim/MoYuan/MoYuan_Skill_02.MoYuan_Skill_02", start=2.587, impact=2.867, finish=3.127}, shieldImpact = "contact", hitWindows = {2.8673,2.9434} },
      { name = "转身打后面", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 3.33, impactSeconds = 0.838, pose = {asset="/HuaShira/Characters/Hero/MoTian/Anim/MoYuan/MoYuan_SpecialAttack_05.MoYuan_SpecialAttack_05", start=0.558, impact=0.838, finish=1.098}, shieldImpact = "contact", hitWindows = {0.8385,0.9430} },
      { name = "跳劈突进", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.5, duration = 3.58, impactSeconds = 1.18, pose = {asset="/HuaShira/Characters/Hero/MoTian/Anim/MoYuan/MoYuan_Skill_03.MoYuan_Skill_03", start=1.450, impact=1.730, finish=1.990}, shieldImpact = "contact", hitWindows = {1.1796,1.2886} },
    },
  },
  ["068_YuZan"] = {
    name = "三号.乐师偶：“玉瓒”",
    actors = { "BP_Monster_FemaleVessel_YuZan_C" },
    capsules = {
      ["BP_Monster_FemaleVessel_YuZan_C"] = {radius=42, height=130},
    },
    armorWear = {
      ["BP_Monster_FemaleVessel_YuZan_C"] = {contact=0.3},
    },
    bloodResistances = {
      ["BP_Monster_FemaleVessel_YuZan_C"] = {small=1, burst=1, nonMeat=true},
    },
    frostResistances = {
      ["BP_Monster_FemaleVessel_YuZan_C"] = {ice=0.3, duration=0.3},
    },
    lightningResistances = {
      ["BP_Monster_FemaleVessel_YuZan_C"] = {damage=-0.16},
    },
    poisonResistances = {
      ["BP_Monster_FemaleVessel_YuZan_C"] = {damage=1, buildup=1},
    },
    codexIcons = {
      ["BP_Monster_FemaleVessel_YuZan_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_FemaleVessel_YuZan_w.T_BP_Monster_FemaleVessel_YuZan_w",
    },
    hpBase = 10000,
    qiBase = 2400.0,
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/Boss/YuZan/SkinParts/YuZan_Body.YuZan_Body",
    idlePose = "/HuaShira/Characters/Boss/YuZan/Anim/YuZan_Battle_Idle.YuZan_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_l_Socket", asset="/HuaShira/Characters/Boss/YuZan/Weapon/YuZan_Weapon.YuZan_Weapon", parent="body", socket="weapon_l_Socket" },
      },
    },
    displayParts = {
      { name="meshhead", asset="/HuaShira/Characters/Boss/YuZan/SkinParts/YuZan_Head.YuZan_Head", parent="body" },
      { name="CA_YuZan_Cloth02", asset="/HuaShira/Characters/Boss/YuZan/SkinParts/CA_YuZan_Cloth02.CA_YuZan_Cloth02", parent="body", cloth=true },
      { name="CA_YuZan_Cloth03", asset="/HuaShira/Characters/Boss/YuZan/SkinParts/CA_YuZan_Cloth03.CA_YuZan_Cloth03", parent="body", cloth=true },
      { name="CA_YuZan_Hair01", asset="/HuaShira/Characters/Boss/YuZan/SkinParts/CA_YuZan_Hair.CA_YuZan_Hair", parent="body", cloth=true },
      { name="CA_YuZan_Cloth01", asset="/HuaShira/Characters/Boss/YuZan/SkinParts/CA_YuZan_Cloth01.CA_YuZan_Cloth01", parent="body", cloth=true },
    },
    moves = {
      { name = "近战02", kind = "normal", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0, duration = 6.3, impactSeconds = 0.948, pose = {asset="/HuaShira/Characters/Boss/YuZan/Anim/YuZan_Skill_03.YuZan_Skill_03", start=0.668, impact=0.948, finish=1.208}, shieldImpact = "contact", hitWindows = {0.9483,1.0690,1.8895,2.0102,2.8418,2.8751,4.1923,4.2257} },
      { name = "近战爪子+异步黑洞吸", kind = "special", mult = 0.8, pressure = 0.8, weight = 200, costShare = 0.3, duration = 6.13, impactSeconds = 1.269, pose = {asset="/HuaShira/Characters/Boss/YuZan/Anim/YuZan_Skill_07.YuZan_Skill_07", start=0.989, impact=1.269, finish=1.529}, shieldImpact = "contact", hitWindows = {1.2692,1.3899,3.3674,3.4008} },
      { name = "近战攻击然后后撤", kind = "special", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0.5, duration = 6.33, impactSeconds = 1.154, pose = {asset="/HuaShira/Characters/Boss/YuZan/Anim/YuZan_Skill_02.YuZan_Skill_02", start=0.874, impact=1.154, finish=1.414}, shieldImpact = "contact", hitWindows = {1.1539,1.2746,1.6116,1.7323,2.2808,2.3142,2.6667,2.7000,3.1366,3.1699} },
      { name = "右闪近战爪+小白球", kind = "special", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0.3, duration = 6.5, impactSeconds = 1.223, pose = {asset="/HuaShira/Characters/Boss/YuZan/Anim/YuZan_Skill_05.YuZan_Skill_05", start=0.943, impact=1.223, finish=1.483}, shieldImpact = "contact", hitWindows = {1.2229,1.3436,1.7650,1.8857,2.3873,2.5080,4.1404,4.1757} },
    },
  },
  ["069_GuiChai_Red"] = {
    name = "鬼差队长：火流星",
    actors = { "BP_Monster_GuiChai_Black_TwinBlade_Summon_01_C", "BP_Monster_GuiChai_Black_TwinBlade_Summon_02_C", "BP_Monster_GuiChai_Red_C", "BP_Monster_GuiChai_Red_SnapPoint_01_C", "BP_Monster_GuiChai_Red_SnapPoint_02_C", "BP_Monster_GuiChai_Red_SummonBase_C", "BP_Monster_GuiChai_Red_SummonPoint_01_C", "BP_Monster_GuiChai_Red_SummonPoint_02_C" },
    capsules = {
      ["BP_Monster_GuiChai_Red_C"] = {radius=50, height=120},
    },
    armorWear = {
      ["BP_Monster_GuiChai_Black_TwinBlade_Summon_01_C"] = {contact=0.3},
      ["BP_Monster_GuiChai_Black_TwinBlade_Summon_02_C"] = {contact=0.3},
      ["BP_Monster_GuiChai_Red_C"] = {contact=0.3},
    },
    lightningResistances = {
      ["BP_Monster_GuiChai_Black_TwinBlade_Summon_01_C"] = {damage=0.3},
      ["BP_Monster_GuiChai_Black_TwinBlade_Summon_02_C"] = {damage=0.3},
      ["BP_Monster_GuiChai_Red_C"] = {damage=0.3},
    },
    codexIcons = {
      ["BP_Monster_GuiChai_Red_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_GuiChai_Red_w.T_BP_Monster_GuiChai_Red_w",
    },
    hpBase = 8000,
    variantHp = {
      ["BP_Monster_GuiChai_Black_TwinBlade_Summon_01_C"] = 1800.0,
      ["BP_Monster_GuiChai_Black_TwinBlade_Summon_02_C"] = 1800.0,
    },
    qiBase = 2400.0,
    variantQi = {
      ["BP_Monster_GuiChai_Black_TwinBlade_Summon_01_C"] = 1000.0,
      ["BP_Monster_GuiChai_Black_TwinBlade_Summon_02_C"] = 1000.0,
      ["BP_Monster_GuiChai_Red_SnapPoint_01_C"] = 0,
      ["BP_Monster_GuiChai_Red_SnapPoint_02_C"] = 0,
      ["BP_Monster_GuiChai_Red_SummonBase_C"] = 0,
      ["BP_Monster_GuiChai_Red_SummonPoint_01_C"] = 0,
      ["BP_Monster_GuiChai_Red_SummonPoint_02_C"] = 0,
    },
    pressureBase = 100.0,
    variantPressure = {
      ["BP_Monster_GuiChai_Red_SnapPoint_01_C"] = 0,
      ["BP_Monster_GuiChai_Red_SnapPoint_02_C"] = 0,
      ["BP_Monster_GuiChai_Red_SummonBase_C"] = 0,
      ["BP_Monster_GuiChai_Red_SummonPoint_01_C"] = 0,
      ["BP_Monster_GuiChai_Red_SummonPoint_02_C"] = 0,
    },
    attackBase = 100.0,
    variantAttack = {
      ["BP_Monster_GuiChai_Red_SnapPoint_01_C"] = 0,
      ["BP_Monster_GuiChai_Red_SnapPoint_02_C"] = 0,
      ["BP_Monster_GuiChai_Red_SummonBase_C"] = 0,
      ["BP_Monster_GuiChai_Red_SummonPoint_01_C"] = 0,
      ["BP_Monster_GuiChai_Red_SummonPoint_02_C"] = 0,
    },
    inflictionBase = 1200.0,
    variantInfliction = {
      ["BP_Monster_GuiChai_Black_TwinBlade_Summon_01_C"] = 1000.0,
      ["BP_Monster_GuiChai_Black_TwinBlade_Summon_02_C"] = 1000.0,
      ["BP_Monster_GuiChai_Red_SnapPoint_01_C"] = 0,
      ["BP_Monster_GuiChai_Red_SnapPoint_02_C"] = 0,
      ["BP_Monster_GuiChai_Red_SummonBase_C"] = 0,
      ["BP_Monster_GuiChai_Red_SummonPoint_01_C"] = 0,
      ["BP_Monster_GuiChai_Red_SummonPoint_02_C"] = 0,
    },
    displayAsset = "/HuaShira/Characters/Monster/GuiChai_Red/SkinParts/GuiChaiRed_Body.GuiChaiRed_Body",
    idlePose = "/HuaShira/Characters/Monster/GuiChai_Red/Anim/GuiChai_Red_Battle_Idle.GuiChai_Red_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r", asset="/HuaShira/Characters/Monster/GuiChai_Red_P2/Weapon/GuiChai_Red_Weapon.GuiChai_Red_Weapon", parent="body", socket="weapon_r" },
        { name="weapon_l", asset="/HuaShira/Characters/Monster/GuiChai_Red_P2/Weapon/GuiChai_Red_Weapon.GuiChai_Red_Weapon", parent="body", socket="weapon_l" },
      },
      {
        { name="weapon_r", asset="/HuaShira/Weapon/Monster/GuiChai/GuiChai_Black_Knife.GuiChai_Black_Knife", parent="body", socket="weapon_r", scale3D={ X=1.7, Y=1.7, Z=1.7 } },
      },
    },
    weaponSet = 1,
    variantWeaponSet = {
      ["BP_Monster_GuiChai_Black_TwinBlade_Summon_01_C"] = 2,
      ["BP_Monster_GuiChai_Black_TwinBlade_Summon_02_C"] = 2,
    },
    displayParts = {
      { name="CA_GuiChaiRed_Cloth02", asset="/HuaShira/Characters/Monster/GuiChai_Red/SkinParts/CA_GuiChaiRed_Cloth02.CA_GuiChaiRed_Cloth02", parent="body", cloth=true },
      { name="CA_GuiChaiRed_Cloth01", asset="/HuaShira/Characters/Monster/GuiChai_Red/SkinParts/CA_GuiChaiRed_Cloth01.CA_GuiChaiRed_Cloth01", parent="body", cloth=true },
      { name="CA_GuiChaiRed_Cloth03", asset="/HuaShira/Characters/Monster/GuiChai_Red/SkinParts/CA_GuiChaiRed_Cloth03.CA_GuiChaiRed_Cloth03", parent="body", cloth=true },
    },
    moves = {
      { name = "蓄力重横扫", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 4.43, impactSeconds = 2.279, pose = {asset="/HuaShira/Characters/Monster/GuiChai_Red/Anim/GuiChai_Red_Skill_10_BanBen3.GuiChai_Red_Skill_10_BanBen3", start=1.999, impact=2.279, finish=2.539}, fire = 1, shieldImpact = "contact", hitWindows = {2.2793,2.3708} },
      { name = "右跳攻击", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 3.93, impactSeconds = 1.551, pose = {asset="/HuaShira/Characters/Monster/GuiChai_Red/Anim/GuiChai_Red_Skill_09.GuiChai_Red_Skill_09", start=1.271, impact=1.551, finish=1.811}, shieldImpact = "contact", hitWindows = {1.5511,1.7400} },
      { name = "后撤大横扫", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 4.07, impactSeconds = 1.107, pose = {asset="/HuaShira/Characters/Monster/GuiChai_Red/Anim/GuiChai_Red_Skill_06.GuiChai_Red_Skill_06", start=0.827, impact=1.107, finish=1.367}, shieldImpact = "contact", hitWindows = {1.1073,1.3570} },
      { name = "后撤扔标", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 4.43, impactSeconds = 1.982, pose = {asset="/HuaShira/Characters/Monster/GuiChai_Red/Anim/GuiChai_Red_Skill_10_BanBen1.GuiChai_Red_Skill_10_BanBen1", start=1.702, impact=1.982, finish=2.242}, shieldImpact = "contact", hitWindows = {1.9824,2.1824} },
    },
  },
  ["070_GuiChai_Cyan"] = {
    name = "鬼差高手：断肠",
    actors = { "BP_Monster_GuiChai_Cyan_ShuangYue_C", "BP_Monster_GuiChai_Cyan_ShuangYue_LengTu_C" },
    capsules = {
      ["BP_Monster_GuiChai_Cyan_ShuangYue_C"] = {radius=42, height=120},
      ["BP_Monster_GuiChai_Cyan_ShuangYue_LengTu_C"] = {radius=42, height=120},
    },
    armorWear = {
      ["BP_Monster_GuiChai_Cyan_ShuangYue_C"] = {contact=0.2},
      ["BP_Monster_GuiChai_Cyan_ShuangYue_LengTu_C"] = {contact=0.2},
    },
    lightningResistances = {
      ["BP_Monster_GuiChai_Cyan_ShuangYue_C"] = {damage=0.3},
      ["BP_Monster_GuiChai_Cyan_ShuangYue_LengTu_C"] = {damage=0.3},
    },
    codexNames = {
      ["BP_Monster_GuiChai_Cyan_ShuangYue_C"] = "鬼差高手：断肠",
    },
    codexIcons = {
      ["BP_Monster_GuiChai_Cyan_ShuangYue_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_GuiChai_Cyan_ShuangYue_w.T_BP_Monster_GuiChai_Cyan_ShuangYue_w",
    },
    hpBase = 9000,
    variantHp = {
      ["BP_Monster_GuiChai_Cyan_ShuangYue_LengTu_C"] = 4500.0,
    },
    qiBase = 2400.0,
    variantQi = {
      ["BP_Monster_GuiChai_Cyan_ShuangYue_LengTu_C"] = 1200.0,
    },
    pressureBase = 100.0,
    variantPressure = {
      ["BP_Monster_GuiChai_Cyan_ShuangYue_LengTu_C"] = 70.0,
    },
    attackBase = 100.0,
    variantAttack = {
      ["BP_Monster_GuiChai_Cyan_ShuangYue_LengTu_C"] = 70.0,
    },
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/Monster/GuiChai_Cyan/SkinPart/GuiChai_Cyan_Body.GuiChai_Cyan_Body",
    idlePose = "/HuaShira/Characters/Monster/GuiChai_Cyan/Anim/GuiChai_Cyan_Battle_Idle.GuiChai_Cyan_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r", asset="/HuaShira/Characters/Monster/GuiChai_Cyan/Weapon/GuiChai_Cyan_Weapon.GuiChai_Cyan_Weapon", parent="body", socket="weapon_r" },
        { name="weapon_l", asset="/HuaShira/Characters/Monster/GuiChai_Cyan/Weapon/GuiChai_Cyan_Weapon.GuiChai_Cyan_Weapon", parent="body", socket="weapon_l" },
      },
    },
    displayParts = {
      { name="CA_GuiChai_Cloak", asset="/HuaShira/Characters/Monster/GuiChai_Cyan/SkinPart/Cloth/CA_GuiChai_Cloak.CA_GuiChai_Cloak", parent="body", cloth=true },
      { name="CA_GuiChai_Robe", asset="/HuaShira/Characters/Monster/GuiChai_Cyan/SkinPart/Cloth/CA_GuiChai_Robe.CA_GuiChai_Robe", parent="body", cloth=true },
      { name="CA_GuiChai_Sleeve", asset="/HuaShira/Characters/Monster/GuiChai_Cyan/SkinPart/Cloth/CA_GuiChai_Sleeve.CA_GuiChai_Sleeve", parent="body", cloth=true },
    },
    variants = {
      ["BP_Monster_GuiChai_Cyan_ShuangYue_C"] = {
        idlePose = "/HuaShira/Characters/Monster/GuiChai_Cyan/Anim/GuiChai_Cyan_Battle_Idle.GuiChai_Cyan_Battle_Idle",
        moves = {
          { name = "突击踢+蓝眼风车", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 4.55, impactSeconds = 1.053, pose = {asset="/HuaShira/Characters/Monster/GuiChai_Cyan/Anim/GuiChai_Cyan_Attack_02_AAAAAA.GuiChai_Cyan_Attack_02_AAAAAA", start=0.773, impact=1.053, finish=1.313}, shieldImpact = "contact", hitWindows = {1.0535,1.2035,1.7012,1.7853,1.8512,1.9353,2.0082,2.0923,2.1696,2.2610} },
          { name = "跳斩", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 1.87, impactSeconds = 0.877, pose = {asset="/HuaShira/Characters/Monster/GuiChai_Cyan/Anim/GuiChai_Cyan_SpecialAttack_04.GuiChai_Cyan_SpecialAttack_04", start=0.597, impact=0.877, finish=1.137}, shieldImpact = "contact", hitWindows = {0.8771,0.9825} },
          { name = "红眼三连飞镖", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.5, duration = 3.67, impactSeconds = 1.282, pose = {asset="/HuaShira/Characters/Monster/GuiChai_Cyan/Anim/GuiChai_Cyan_Attack_02_C.GuiChai_Cyan_Attack_02_C", start=1.002, impact=1.282, finish=1.542}, shieldImpact = "contact", hitWindows = {1.2816,1.4283,1.6274,2.0039} },
          { name = "绕右边三连击", kind = "special", mult = 0.6, pressure = 0.6, weight = 100, costShare = 0.3, duration = 2.92, impactSeconds = 0.978, pose = {asset="/HuaShira/Characters/Monster/GuiChai_Cyan/Anim/GuiChai_Cyan_Skill_01_A.GuiChai_Cyan_Skill_01_A", start=0.698, impact=0.978, finish=1.238}, shieldImpact = "contact", hitWindows = {0.9779,1.0833,1.2392,1.3446,1.7411,1.8465} },
        },
      },
    },
    moves = {
      { name = "突击踢+蓝眼风车", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 4.55, impactSeconds = 1.053, pose = {asset="/HuaShira/Characters/Monster/GuiChai_Cyan/Anim/GuiChai_Cyan_Attack_02_AAAAAA.GuiChai_Cyan_Attack_02_AAAAAA", start=0.773, impact=1.053, finish=1.313}, shieldImpact = "contact", hitWindows = {1.0535,1.2035,1.7012,1.7853,1.8512,1.9353,2.0082,2.0923,2.1696,2.2610} },
      { name = "跳斩", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 1.87, impactSeconds = 0.877, pose = {asset="/HuaShira/Characters/Monster/GuiChai_Cyan/Anim/GuiChai_Cyan_SpecialAttack_04.GuiChai_Cyan_SpecialAttack_04", start=0.597, impact=0.877, finish=1.137}, shieldImpact = "contact", hitWindows = {0.8771,0.9825} },
      { name = "红眼三连飞镖", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.5, duration = 3.67, impactSeconds = 1.282, pose = {asset="/HuaShira/Characters/Monster/GuiChai_Cyan/Anim/GuiChai_Cyan_Attack_02_C.GuiChai_Cyan_Attack_02_C", start=1.002, impact=1.282, finish=1.542}, shieldImpact = "contact", hitWindows = {1.2816,1.4283,1.6274,2.0039} },
      { name = "绕右边三连击", kind = "special", mult = 0.6, pressure = 0.6, weight = 100, costShare = 0.3, duration = 2.92, impactSeconds = 0.978, pose = {asset="/HuaShira/Characters/Monster/GuiChai_Cyan/Anim/GuiChai_Cyan_Skill_01_A.GuiChai_Cyan_Skill_01_A", start=0.698, impact=0.978, finish=1.238}, shieldImpact = "contact", hitWindows = {0.9779,1.0833,1.2392,1.3446,1.7411,1.8465} },
    },
  },
  ["072_CanQu_BiYuan"] = {
    name = "天玄派：毕远掌门残躯",
    actors = { "BP_Monster_BiYuan_C" },
    capsules = {
      ["BP_Monster_BiYuan_C"] = {radius=78, height=124.8},
    },
    armorWear = {
      ["BP_Monster_BiYuan_C"] = {contact=3},
    },
    lightningResistances = {
      ["BP_Monster_BiYuan_C"] = {damage=0.3},
    },
    poisonResistances = {
      ["BP_Monster_BiYuan_C"] = {damage=-0.16, buildup=-0.16},
    },
    codexIcons = {
      ["BP_Monster_BiYuan_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_BiYuan_w.T_BP_Monster_BiYuan_w",
    },
    hpBase = 10000,
    qiBase = 2400.0,
    pressureBase = 130.0,
    attackBase = 130.0,
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/EliteMonster/CanQu_BiYuan/CanQu_BiYuan.CanQu_BiYuan",
    idlePose = "/HuaShira/Characters/EliteMonster/CanQu_BiYuan/Anim/CanQu_BiYuan_Battle_Idle.CanQu_BiYuan_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/EliteMonster/CanQu_BiYuan/Weapon/BiYuan_Weapon.BiYuan_Weapon", parent="body", socket="weapon_r_Socket", scale3D={ X=1.2, Y=1.2, Z=1.2 } },
      },
    },
    displayParts = {
      { name="CA_Cloth01", asset="/HuaShira/Characters/EliteMonster/CanQu_BiYuan/SkinParts/CA_CanQu_BiYuan.CA_CanQu_BiYuan", parent="body", cloth=true },
    },
    moves = {
      { name = "蓄力下劈", kind = "normal", mult = 5.0, pressure = 1, weight = 100, costShare = 0, duration = 4.57, impactSeconds = 1.774, pose = {asset="/HuaShira/Characters/EliteMonster/CanQu_BiYuan/Anim/CanQu_BiYuan_SpecialAttack_03.CanQu_BiYuan_SpecialAttack_03", start=1.494, impact=1.774, finish=2.034}, shieldImpact = "contact", hitWindows = {1.7739,1.9312} },
      { name = "毕远 · GP标识 · 01", kind = "special", mult = 5.0, pressure = 1, weight = 100, costShare = 0.4, duration = 3.57, impactSeconds = 1.789, pose = {asset="/HuaShira/Characters/EliteMonster/CanQu_BiYuan/Anim/CanQu_BiYuan_SpecialAttack_03.CanQu_BiYuan_SpecialAttack_03", start=1.509, impact=1.789, finish=2.049}, shieldImpact = "contact", hitWindows = {1.7887,1.9460} },
      { name = "毕远 · GP标识 · 快速", kind = "special", mult = 5.0, pressure = 1, weight = 100, costShare = 0.4, duration = 3.57, impactSeconds = 1.789, pose = {asset="/HuaShira/Characters/EliteMonster/CanQu_BiYuan/Anim/CanQu_BiYuan_SpecialAttack_03.CanQu_BiYuan_SpecialAttack_03", start=1.509, impact=1.789, finish=2.049}, shieldImpact = "contact", hitWindows = {1.7887,1.9460} },
      { name = "右走下劈", kind = "special", mult = 5.0, pressure = 1, weight = 100, costShare = 0.5, duration = 4.6, impactSeconds = 1.814, pose = {asset="/HuaShira/Characters/EliteMonster/CanQu_BiYuan/Anim/CanQu_BiYuan_SpecialAttack_05_R.CanQu_BiYuan_SpecialAttack_05_R", start=1.534, impact=1.814, finish=2.074}, shieldImpact = "contact", hitWindows = {1.8138,1.9951} },
    },
  },
  ["073_YanQianSui"] = {
    name = "琴女烟千岁",
    actors = { "BP_Monster_YanQianSui_C" },
    capsules = {
      ["BP_Monster_YanQianSui_C"] = {radius=48, height=110},
    },
    armorWear = {
      ["BP_Monster_YanQianSui_C"] = {contact=0.3},
    },
    frostResistances = {
      ["BP_Monster_YanQianSui_C"] = {ice=-0.16, duration=-0.16},
    },
    lightningResistances = {
      ["BP_Monster_YanQianSui_C"] = {damage=0.3},
    },
    codexIcons = {
      ["BP_Monster_YanQianSui_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_YanQianSui_w.T_BP_Monster_YanQianSui_w",
    },
    hpBase = 6000,
    qiBase = 2400.0,
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/EliteMonster/YanQianSui/SkinParts/YanQianSui_Body.YanQianSui_Body",
    idlePose = "/HuaShira/Characters/EliteMonster/YanQianSui/Anim/YanQianSui_Battle_Idle.YanQianSui_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r", asset="/HuaShira/Characters/EliteMonster/YanQianSui/Weapon/YanQianSui_Weapon.YanQianSui_Weapon", parent="body", socket="weapon_r" },
      },
    },
    displayParts = {
      { name="CA_SM_GuWanYue_Hair", asset="/HuaShira/Characters/EliteMonster/GuWanYue/SkinParts/Cloth/CA_SM_GuWanYue_Hair.CA_SM_GuWanYue_Hair", parent="body", cloth=true },
      { name="CA_YanQianSui_Cloth01", asset="/HuaShira/Characters/EliteMonster/YanQianSui/SkinParts/CA_YanQianSui_Cloth01.CA_YanQianSui_Cloth01", parent="body", cloth=true },
      { name="CA_YanQianSui_Cloth02", asset="/HuaShira/Characters/EliteMonster/YanQianSui/SkinParts/CA_YanQianSui_Cloth02.CA_YanQianSui_Cloth02", parent="body", cloth=true },
    },
    moves = {
      { name = "后撤扔琴", kind = "normal", mult = 1.0, pressure = 1, weight = 200, costShare = 0, duration = 4.75, impactSeconds = 0.905, pose = {asset="/HuaShira/Characters/EliteMonster/YanQianSui/Anim/YanQianSui_SpecialAttack_02_B.YanQianSui_SpecialAttack_02_B", start=0.625, impact=0.905, finish=1.165}, shieldImpact = "contact", hitWindows = {0.9047,1.0360,1.6311,1.9811} },
      { name = "突进技", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.5, duration = 7.53, impactSeconds = 1.159, pose = {asset="/HuaShira/Characters/EliteMonster/YanQianSui/Anim/YanQianSui_Skill_01.YanQianSui_Skill_01", start=0.879, impact=1.159, finish=1.419}, shieldImpact = "contact", hitWindows = {1.1586,1.6586} },
      { name = "踢腿飞天混沌火", kind = "normal", mult = 1.0, pressure = 1, weight = 200, costShare = 0, duration = 7.17, impactSeconds = 1.006, pose = {asset="/HuaShira/Characters/EliteMonster/YanQianSui/Anim/YanQianSui_Fly_Skill_05.YanQianSui_Fly_Skill_05", start=0.726, impact=1.006, finish=1.266}, shieldImpact = "contact", hitWindows = {1.0057,1.1103,1.1123,1.2060} },
      { name = "红蓝眼砸地", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 4.9, impactSeconds = 1.681, pose = {asset="/HuaShira/Characters/EliteMonster/YanQianSui/Anim/YanQianSui_SpecialAttack_06_BanBen2.YanQianSui_SpecialAttack_06_BanBen2", start=1.401, impact=1.681, finish=1.941}, hitWindows = {1.6811,2.3402} },
    },
  },
  ["074_WuLengShuang"] = {
    name = "软剑乌冷霜",
    actors = { "BP_Monster_WuLengShuang_C" },
    capsules = {
      ["BP_Monster_WuLengShuang_C"] = {radius=46.2, height=105.6},
    },
    armorWear = {
      ["BP_Monster_WuLengShuang_C"] = {contact=0.3},
    },
    codexIcons = {
      ["BP_Monster_WuLengShuang_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_WuLengShuang_w.T_BP_Monster_WuLengShuang_w",
    },
    hpBase = 9000,
    qiBase = 2400.0,
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/EliteMonster/WuLengShuang/SkinParts/WuLengShuang_Body.WuLengShuang_Body",
    idlePose = "/HuaShira/Characters/EliteMonster/WuLengShuang/Anim/WuLengShuang_Battle_Idle.WuLengShuang_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/EliteMonster/WuLengShuang/Weapon/WuLengShuang_Weapon.WuLengShuang_Weapon", parent="body", socket="weapon_r_Socket" },
      },
    },
    displayParts = {
      { name="CA_WuLengShuang_Cloth_02", asset="/HuaShira/Characters/EliteMonster/WuLengShuang/SkinParts/Cloth/CA_SM_WuLengSHuang_Cloth_02.CA_SM_WuLengSHuang_Cloth_02", parent="body", cloth=true },
      { name="CA_WuLengShuang_Cloth_03", asset="/HuaShira/Characters/EliteMonster/WuLengShuang/SkinParts/Cloth/CA_SM_WuLengSHuang_Cloth_03.CA_SM_WuLengSHuang_Cloth_03", parent="body", cloth=true },
      { name="CA_WuLengShuang_Hair_01", asset="/HuaShira/Characters/EliteMonster/WuLengShuang/SkinParts/Cloth/CA_SM_WuLengSHuang_Hair.CA_SM_WuLengSHuang_Hair", parent="body", cloth=true },
      { name="meshhead", asset="/HuaShira/Characters/EliteMonster/WuLengShuang/SkinParts/WuLengShuang_Head.WuLengShuang_Head", parent="body" },
      { name="CA_WuLengShuang_Cloth_01", asset="/HuaShira/Characters/EliteMonster/WuLengShuang/SkinParts/Cloth/CA_SM_WuLengSHuang_Cloth_01.CA_SM_WuLengSHuang_Cloth_01", parent="body", cloth=true },
    },
    moves = {
      { name = "轻攻击", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 2.83, impactSeconds = 0.356, pose = {asset="/HuaShira/Characters/EliteMonster/WuLengShuang/Anim/WuLengShuang_Heavy_01.WuLengShuang_Heavy_01", start=0.076, impact=0.356, finish=0.616}, shieldImpact = "contact", hitWindows = {0.3556,0.5116,0.8980,1.0990} },
      { name = "伸展重攻击", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.2, duration = 2.23, impactSeconds = 0.307, pose = {asset="/HuaShira/Characters/EliteMonster/WuLengShuang/Anim/WuLengShuang_Heavy_02.WuLengShuang_Heavy_02", start=0.027, impact=0.307, finish=0.567}, shieldImpact = "contact", hitWindows = {0.3068,0.4007,0.7081,0.8630} },
      { name = "后撤重攻击", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 3.33, impactSeconds = 1.13, pose = {asset="/HuaShira/Characters/EliteMonster/WuLengShuang/Anim/WuLengShuang_Attack_03.WuLengShuang_Attack_03", start=0.850, impact=1.130, finish=1.390}, shieldImpact = "contact", hitWindows = {1.1305,1.3436} },
      { name = "跳跃攻击", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 3.77, impactSeconds = 0.204, pose = {asset="/HuaShira/Characters/EliteMonster/WuLengShuang/Anim/WuLengShuang_Attack_10.WuLengShuang_Attack_10", start=0.000, impact=0.204, finish=0.464}, shieldImpact = "contact", hitWindows = {0.2044,0.3603,0.6005,0.8287,1.0334,1.1777} },
    },
  },
  ["075_GuiChai_Red_P2"] = {
    name = "火流星：磷火意识",
    actors = { "BP_Monster_GuiChai_Red_P2_C" },
    capsules = {
      ["BP_Monster_GuiChai_Red_P2_C"] = {radius=42, height=120},
    },
    armorWear = {
      ["BP_Monster_GuiChai_Red_P2_C"] = {contact=0.3},
    },
    lightningResistances = {
      ["BP_Monster_GuiChai_Red_P2_C"] = {damage=0.3},
    },
    codexIcons = {
      ["BP_Monster_GuiChai_Red_P2_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_GuiChai_Red_P2_w.T_BP_Monster_GuiChai_Red_P2_w",
    },
    hpBase = 10000,
    qiBase = 2400.0,
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/Monster/GuiChai_Red_P2/SkinParts/GuiChaiRed_Body.GuiChaiRed_Body",
    idlePose = "/HuaShira/Characters/Monster/GuiChai_Red_P2/Anim/GuiChai_Red_P2_Battle_Idle.GuiChai_Red_P2_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r", asset="/HuaShira/Characters/Monster/GuiChai_Red_P2/Weapon/GuiChai_Red_Weapon.GuiChai_Red_Weapon", parent="body", socket="weapon_r" },
        { name="weapon_l", asset="/HuaShira/Characters/Monster/GuiChai_Red_P2/Weapon/GuiChai_Red_Weapon.GuiChai_Red_Weapon", parent="body", socket="weapon_l" },
      },
    },
    displayParts = {
      { name="CA_GuiChaiRed_Cloth03", asset="/HuaShira/Characters/Monster/GuiChai_Red/SkinParts/CA_GuiChaiRed_Cloth03.CA_GuiChaiRed_Cloth03", parent="body", cloth=true },
      { name="CA_GuiChaiRed_Cloth02", asset="/HuaShira/Characters/Monster/GuiChai_Red/SkinParts/CA_GuiChaiRed_Cloth02.CA_GuiChaiRed_Cloth02", parent="body", cloth=true },
      { name="CA_GuiChaiRed_Cloth01", asset="/HuaShira/Characters/Monster/GuiChai_Red/SkinParts/CA_GuiChaiRed_Cloth01.CA_GuiChaiRed_Cloth01", parent="body", cloth=true },
    },
    moves = {
      { name = "投技", kind = "normal", mult = 0.5, pressure = 1, weight = 200, costShare = 0, duration = 6.63, impactSeconds = 1.55, pose = {asset="/HuaShira/Characters/Monster/GuiChai_Red_P2/Anim/GuiChai_Red_P2_GEx_02_Miss.GuiChai_Red_P2_GEx_02_Miss", start=1.270, impact=1.550, finish=1.810}, fire = 0.5, shieldImpact = "contact", hitWindows = {1.5504,1.7704,3.0689,3.1889} },
      { name = "前跳蓝眼砸地", kind = "special", mult = 1.0, pressure = 1, weight = 150, costShare = 0.5, duration = 3.83, impactSeconds = 1.277, pose = {asset="/HuaShira/Characters/Monster/GuiChai_Red_P2/Anim/GuiChai_Red_P2_Skill_20.GuiChai_Red_P2_Skill_20", start=0.997, impact=1.277, finish=1.537}, fire = 1, shieldImpact = "contact", hitWindows = {1.2765,1.3591} },
      { name = "180度激光", kind = "special", mult = 1.0, pressure = 0, weight = 100, costShare = 0.5, duration = 5.1, impactSeconds = 1.398, pose = {asset="/HuaShira/Characters/Monster/GuiChai_Red_P2/Anim/GuiChai_Red_P2_Skill_11.GuiChai_Red_P2_Skill_11", start=1.118, impact=1.398, finish=1.658}, fire = 1, hitWindows = {1.3983,2.5880} },
      { name = "后跳大砸地 黑光", kind = "special", mult = 0.5, pressure = 1, weight = 100, costShare = 0.5, duration = 3.83, impactSeconds = 1.334, pose = {asset="/HuaShira/Characters/Monster/GuiChai_Red_P2/Anim/GuiChai_Red_P2_Skill_06.GuiChai_Red_P2_Skill_06", start=1.054, impact=1.334, finish=1.594}, fire = 0.5, hitWindows = {1.3337,1.4337} },
    },
  },
  ["076_ZuoShang_P2"] = {
    name = "龙体左殇",
    actors = { "BP_Monster_ZuoShang_P2_C", "BP_Monster_ZuoShang_P2_Stand_C" },
    capsules = {
      ["BP_Monster_ZuoShang_P2_C"] = {radius=48, height=130},
      ["BP_Monster_ZuoShang_P2_Stand_C"] = {radius=48, height=130},
    },
    armorWear = {
      ["BP_Monster_ZuoShang_P2_C"] = {contact=3},
      ["BP_Monster_ZuoShang_P2_Stand_C"] = {contact=3},
    },
    bloodResistances = {
      ["BP_Monster_ZuoShang_P2_C"] = {small=1, burst=1, damage=0.8, nonMeat=true},
      ["BP_Monster_ZuoShang_P2_Stand_C"] = {small=1, burst=1, damage=0.8, nonMeat=true},
    },
    frostResistances = {
      ["BP_Monster_ZuoShang_P2_C"] = {ice=0.8, duration=1},
      ["BP_Monster_ZuoShang_P2_Stand_C"] = {ice=0.8, duration=1},
    },
    lightningResistances = {
      ["BP_Monster_ZuoShang_P2_C"] = {damage=0.8},
      ["BP_Monster_ZuoShang_P2_Stand_C"] = {damage=0.8},
    },
    poisonResistances = {
      ["BP_Monster_ZuoShang_P2_C"] = {damage=0.8, buildup=1},
      ["BP_Monster_ZuoShang_P2_Stand_C"] = {damage=0.8, buildup=1},
    },
    codexIcons = {
      ["BP_Monster_ZuoShang_P2_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_ZuoShang_P2_w.T_BP_Monster_ZuoShang_P2_w",
    },
    hpBase = 13000,
    qiBase = 3000.0,
    pressureBase = 120.0,
    attackBase = 120.0,
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/EliteBoss/ZuoShang_LongTi/SkinParts/ZuoShang_LongTi_Body.ZuoShang_LongTi_Body",
    idlePose = { asset="/HuaShira/Characters/EliteBoss/ZuoShang_LongTi/Anim/ZuoShang_LongTi_Skill_21_NoRotate.ZuoShang_LongTi_Skill_21_NoRotate", span=0.10, cycle=3.20 },
    weaponSets = {
      {
        { name="weapon_r", asset="/HuaShira/Characters/EliteBoss/ZuoShang_LongTi/Weapon/ZuoShang_LongTi_Weapon.ZuoShang_LongTi_Weapon", parent="body", socket="weapon_r" },
      },
    },
    displayParts = {
      { name="meshhead", asset="/HuaShira/Characters/EliteBoss/ZuoShang_LongTi/SkinParts/ZuoShang_LongTi_Head.ZuoShang_LongTi_Head", parent="body" },
      { name="CA_ZuoShang_LongTi_Cloth01", asset="/HuaShira/Characters/EliteBoss/ZuoShang_LongTi/SkinParts/CA_ZuoShang_LongTi_Cloth01.CA_ZuoShang_LongTi_Cloth01", parent="body", cloth=true },
    },
    moves = {
      { name = "二连跳劈", kind = "normal", mult = 1.5, pressure = 1, weight = 200, costShare = 0, duration = 3.67, impactSeconds = 0.111, pose = {asset="/HuaShira/Characters/EliteBoss/ZuoShang_LongTi/Anim/ZuoShang_LongTi_Attack_03.ZuoShang_LongTi_Attack_03", start=0.000, impact=0.111, finish=0.371}, hitWindows = {0.1113,2.7188} },
      { name = "S-S21 龙车", kind = "special", mult = 2.0, pressure = 2, weight = 100, costShare = 0.5, duration = 10.73, impactSeconds = 0.762, pose = {asset="/HuaShira/Characters/EliteBoss/ZuoShang_LongTi/Anim/ZuoShang_LongTi_Skill_21_NoRotate.ZuoShang_LongTi_Skill_21_NoRotate", start=0.482, impact=0.762, finish=1.022}, shieldImpact = "contact", hitWindows = {0.7625,0.9569,2.4997,8.0499} },
      { name = "s10加农炮", kind = "special", mult = 1.5, pressure = 1, weight = 100, costShare = 0.5, duration = 3.2, impactSeconds = 0.932, pose = {asset="/HuaShira/Characters/EliteBoss/ZuoShang_LongTi/Anim/ZuoShang_LongTi_Skill_13.ZuoShang_LongTi_Skill_13", start=0.652, impact=0.932, finish=1.192}, hitWindows = {0.9321,0.9654} },
      { name = "Power跳劈", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 3.67, impactSeconds = 1.229, pose = {asset="/HuaShira/Characters/EliteBoss/ZuoShang_LongTi/Anim/ZuoShang_LongTi_Skill_10.ZuoShang_LongTi_Skill_10", start=0.949, impact=1.229, finish=1.489}, shieldImpact = "contact", hitWindows = {1.2292,1.3102} },
    },
  },
  ["077_LengTu"] = {
    name = "梦差：冷荼",
    actors = { "BP_Monster_LengTu_C", "BP_Monster_LengTu_Preview_C" },
    capsules = {
      ["BP_Monster_LengTu_C"] = {radius=60, height=120},
      ["BP_Monster_LengTu_Preview_C"] = {radius=60, height=120},
    },
    codexIcons = {
      ["BP_Monster_LengTu_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_LengTu_w.T_BP_Monster_LengTu_w",
    },
    hpBase = 4500,
    variantHp = {
      ["BP_Monster_LengTu_Preview_C"] = 7000.0,
    },
    qiBase = 1200.0,
    variantQi = {
      ["BP_Monster_LengTu_Preview_C"] = 1800.0,
    },
    pressureBase = 70.0,
    variantPressure = {
      ["BP_Monster_LengTu_Preview_C"] = 100.0,
    },
    attackBase = 70.0,
    variantAttack = {
      ["BP_Monster_LengTu_Preview_C"] = 100.0,
    },
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/EliteBoss/LengTu/SkinParts/LengTu_Body_Npc_Monster.LengTu_Body_Npc_Monster",
    idlePose = "/HuaShira/Characters/EliteBoss/LengTu/Anim/LengTu_Battle_Idle.LengTu_Battle_Idle",
    displayParts = {
      { name="meshhead", asset="/HuaShira/Characters/EliteBoss/LengTu/SkinParts/LengTu_Head.LengTu_Head", parent="body" },
      { name="CA_LengTu_Cloth02", asset="/HuaShira/Characters/EliteBoss/LengTu/SkinParts/CA_LengTu_Cloth02.CA_LengTu_Cloth02", parent="body", cloth=true },
      { name="CA_LengTu_Cloth03", asset="/HuaShira/Characters/EliteBoss/LengTu/SkinParts/CA_LengTu_Cloth03.CA_LengTu_Cloth03", parent="body", cloth=true },
      { name="CA_LengTu_Cloth01", asset="/HuaShira/Characters/EliteBoss/LengTu/SkinParts/Battle/CA_LengTu_Cloth01.CA_LengTu_Cloth01", parent="body", cloth=true },
    },
    moves = {
      { name = "红眼连招", kind = "normal", mult = 1.5, pressure = 0.5, weight = 100, costShare = 0, duration = 4.93, impactSeconds = 2.624, pose = {asset="/HuaShira/Characters/EliteBoss/LengTu/Anim/LengTu_Skill_17.LengTu_Skill_17", start=2.344, impact=2.624, finish=2.884}, hitWindows = {2.6242,2.6842} },
      { name = "蓝眼连招", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 4.98, impactSeconds = 2.413, pose = {asset="/HuaShira/Characters/EliteBoss/LengTu/Anim/LengTu_Skill_22.LengTu_Skill_22", start=2.133, impact=2.413, finish=2.673}, shieldImpact = "contact", hitWindows = {2.4125,2.5325} },
      { name = "大锤蓝光二连", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 6.32, impactSeconds = 2.359, pose = {asset="/HuaShira/Characters/EliteBoss/LengTu/Anim/LengTu_Skill_05.LengTu_Skill_05", start=2.079, impact=2.359, finish=2.619}, shieldImpact = "contact", hitWindows = {2.3586,2.5074,3.3296,3.4220} },
      { name = "双刀三连", kind = "normal", mult = 0.5, pressure = 0.5, weight = 100, costShare = 0, duration = 5.53, impactSeconds = 1.533, pose = {asset="/HuaShira/Characters/EliteBoss/LengTu/Anim/LengTu_Skill_06.LengTu_Skill_06", start=1.253, impact=1.533, finish=1.793}, shieldImpact = "contact", hitWindows = {1.5330,1.6391,2.0143,2.1204,2.9349,3.0410} },
    },
  },
  ["078_MengHua"] = {
    name = "救苦救难梦华圣母娘娘",
    actors = { "BP_Monster_MengHua_C" },
    capsules = {
      ["BP_Monster_MengHua_C"] = {radius=60, height=120},
    },
    armorWear = {
      ["BP_Monster_MengHua_C"] = {contact=0.3},
    },
    bloodResistances = {
      ["BP_Monster_MengHua_C"] = {small=1, burst=1, damage=1},
    },
    frostResistances = {
      ["BP_Monster_MengHua_C"] = {ice=1, duration=1},
    },
    lightningResistances = {
      ["BP_Monster_MengHua_C"] = {damage=1},
    },
    poisonResistances = {
      ["BP_Monster_MengHua_C"] = {damage=1, buildup=1},
    },
    codexIcons = {
      ["BP_Monster_MengHua_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_MengHua_w.T_BP_Monster_MengHua_w",
    },
    hpBase = 10000,
    qiBase = 2400.0,
    pressureBase = 50.0,
    attackBase = 50.0,
    inflictionBase = 100.0,
    displayAsset = "/HuaShira/Characters/EliteBoss/MengHua/SkinParts/MengHua_Body.MengHua_Body",
    idlePose = "/HuaShira/Characters/EliteBoss/MengHua/Anim/MengHua_Battle_Idle.MengHua_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r", asset="/HuaShira/Characters/EliteBoss/MengHua/Weapon/MengHua_Weapon.MengHua_Weapon", parent="body", socket="weapon_r" },
      },
    },
    displayParts = {
      { name="meshhead", asset="/HuaShira/Characters/EliteBoss/MengHua/SkinParts/MengHua_Head.MengHua_Head", parent="body" },
      { name="meshcloth", asset="/HuaShira/Characters/EliteBoss/MengHua/SkinParts/MengHua_HeadOther01.MengHua_HeadOther01", parent="body" },
      { name="CA_MengHua_Cloth_01", asset="/HuaShira/Characters/EliteBoss/MengHua/SkinParts/Cloth/CA_SM_MengHua_Cloth_01.CA_SM_MengHua_Cloth_01", parent="body", cloth=true },
      { name="CA_MengHua_Cloth_02", asset="/HuaShira/Characters/EliteBoss/MengHua/SkinParts/Cloth/CA_SM_MengHua_Cloth_02.CA_SM_MengHua_Cloth_02", parent="body", cloth=true },
      { name="CA_MengHua_Cloth_03", asset="/HuaShira/Characters/EliteBoss/MengHua/SkinParts/Cloth/CA_SM_MengHua_Cloth_03.CA_SM_MengHua_Cloth_03", parent="body", cloth=true },
      { name="CA_MengHua_Hair01", asset="/HuaShira/Characters/EliteBoss/MengHua/SkinParts/Cloth/CA_SM_MengHua_Hair.CA_SM_MengHua_Hair", parent="body", cloth=true },
      { name="CA_MengHua_Cloth_04", asset="/HuaShira/Characters/EliteBoss/MengHua/SkinParts/CA_MengHua_Cloth01.CA_MengHua_Cloth01", parent="body", cloth=true },
    },
    moves = {
      { name = "蓝眼下砸", kind = "normal", mult = 0.2, pressure = 0.2, weight = 180, costShare = 0, duration = 4.53, impactSeconds = 0.937, pose = {asset="/HuaShira/Characters/EliteBoss/MengHua/Anim/MengHua_P2_Attack_01_B.MengHua_P2_Attack_01_B", start=0.657, impact=0.937, finish=1.197}, shieldImpact = "contact", hitWindows = {0.9372,1.2572,2.1553,2.2646} },
      { name = "近距离左位移攻击", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 2.87, impactSeconds = 1.033, pose = {asset="/HuaShira/Characters/EliteBoss/MengHua/Anim/MengHua_P2_Skill_14.MengHua_P2_Skill_14", start=0.753, impact=1.033, finish=1.293}, shieldImpact = "contact", hitWindows = {1.0330,1.1423} },
      { name = "近距离右位移攻击黑光", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 2.93, impactSeconds = 1.184, pose = {asset="/HuaShira/Characters/EliteBoss/MengHua/Anim/MengHua_Skill_13.MengHua_Skill_13", start=0.904, impact=1.184, finish=1.444}, shieldImpact = "contact", hitWindows = {1.1844,1.2937} },
      { name = "远距离右位移攻击", kind = "special", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0.3, duration = 4.53, impactSeconds = 1.516, pose = {asset="/HuaShira/Characters/EliteBoss/MengHua/Anim/MengHua_Skill_03.MengHua_Skill_03", start=1.236, impact=1.516, finish=1.776}, shieldImpact = "contact", hitWindows = {1.5163,1.6256,2.2289,2.3382} },
    },
  },
  ["CanQu_BiHai"] = {
    name = "苦叶寺：碧海大师残躯",
    actors = { "BP_Monster_CanQu_BiHai_ToCenter_C", "BP_Monster_CanQu_BiHai_C", "BP_Monster_CanQu_BiHai_Stand_C" },
    capsules = {
      ["BP_Monster_CanQu_BiHai_C"] = {radius=50.4, height=115.2},
      ["BP_Monster_CanQu_BiHai_Stand_C"] = {radius=50.4, height=115.2},
    },
    armorWear = {
      ["BP_Monster_CanQu_BiHai_C"] = {contact=3},
      ["BP_Monster_CanQu_BiHai_Stand_C"] = {contact=3},
    },
    lightningResistances = {
      ["BP_Monster_CanQu_BiHai_C"] = {damage=0.3},
      ["BP_Monster_CanQu_BiHai_Stand_C"] = {damage=0.3},
    },
    poisonResistances = {
      ["BP_Monster_CanQu_BiHai_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_CanQu_BiHai_Stand_C"] = {damage=-0.16, buildup=-0.16},
    },
    codexIcons = {
      ["BP_Monster_CanQu_BiHai_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_CanQu_BiHai_w.T_BP_Monster_CanQu_BiHai_w",
    },
    hpBase = 8000,
    qiBase = 2000.0,
    variantQi = {
      ["BP_Monster_CanQu_BiHai_ToCenter_C"] = 0,
    },
    pressureBase = 100.0,
    variantPressure = {
      ["BP_Monster_CanQu_BiHai_ToCenter_C"] = 0,
    },
    attackBase = 100.0,
    variantAttack = {
      ["BP_Monster_CanQu_BiHai_ToCenter_C"] = 0,
    },
    inflictionBase = 1200.0,
    variantInfliction = {
      ["BP_Monster_CanQu_BiHai_ToCenter_C"] = 0,
    },
    displayAsset = "/HuaShira/Characters/EliteMonster/CanQu_BiHai/SkinParts/ZhangMenCanQu_Fo_Body.ZhangMenCanQu_Fo_Body",
    idlePose = "/HuaShira/Characters/EliteMonster/CanQu_BiHai/Anim/CanQu_BiHai_Battle_Idle.CanQu_BiHai_Battle_Idle",
    displayParts = {
      { name="CA_ZhangMengCanQu_LeftSleeve01", asset="/HuaShira/Characters/EliteMonster/CanQu_BiHai/SkinParts/Cloth/CA_ZhangMengCanQu_LeftSleeve01.CA_ZhangMengCanQu_LeftSleeve01", parent="body", cloth=true },
      { name="CA_ZhangMengCanQu_RightSleeve01", asset="/HuaShira/Characters/EliteMonster/CanQu_BiHai/SkinParts/Cloth/CA_ZhangMengCanQu_RightSleeve01.CA_ZhangMengCanQu_RightSleeve01", parent="body", cloth=true },
      { name="CA_CanQu_Cloth02", asset="/HuaShira/Characters/EliteMonster/CanQu_BiHai/SkinParts/Cloth/CA_CanQu_Cloth02.CA_CanQu_Cloth02", parent="body", cloth=true },
      { name="CA_ZhangMengCanQu_Skirt", asset="/HuaShira/Characters/EliteMonster/CanQu_BiHai/SkinParts/Cloth/CA_ZhangMengCanQu_Skirt.CA_ZhangMengCanQu_Skirt", parent="body", cloth=true },
    },
    moves = {
      { name = "前踏左掌-非开盾时", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 3.33, impactSeconds = 1.081, pose = {asset="/HuaShira/Characters/EliteMonster/CanQu_BiHai/Anim/CanQu_BiHai_SpecialAttack_01.CanQu_BiHai_SpecialAttack_01", start=0.801, impact=1.081, finish=1.341}, shieldImpact = "contact", hitWindows = {1.0812,1.2450} },
      { name = "技能前飞3连击-非开盾时", kind = "special", mult = 0.5, pressure = 0.5, weight = 100, costShare = 0.2, duration = 3.84, impactSeconds = 1.198, pose = {asset="/HuaShira/Characters/EliteMonster/CanQu_BiHai/Anim/CanQu_BiHai_SpecialAttack_03.CanQu_BiHai_SpecialAttack_03", start=0.918, impact=1.198, finish=1.458}, shieldImpact = "contact", hitWindows = {1.1984,1.2881,1.5798,1.7455,1.9584,2.0668} },
      { name = "原地狮子吼-红眼-非开盾时", kind = "normal", mult = 0.7, pressure = 0.7, weight = 100, costShare = 0, duration = 5.2, impactSeconds = 1.598, pose = {asset="/HuaShira/Characters/EliteMonster/CanQu_BiHai/Anim/CanQu_BiHai_SpecialSkill_01.CanQu_BiHai_SpecialSkill_01", start=1.318, impact=1.598, finish=1.858}, shieldImpact = "contact", hitWindows = {1.5979,3.4990} },
      { name = "蓄力重击-非开盾时", kind = "normal", mult = 0.5, pressure = 0.5, weight = 100, costShare = 0, duration = 4.3, impactSeconds = 0.897, pose = {asset="/HuaShira/Characters/EliteMonster/CanQu_BiHai/Anim/CanQu_BiHai_SpecialAttack_02.CanQu_BiHai_SpecialAttack_02", start=0.617, impact=0.897, finish=1.157}, shieldImpact = "contact", hitWindows = {0.8973,1.0038,1.1178,1.1885,1.8704,1.9938} },
    },
  },
  ["DaTouWaWa"] = {
    name = "哈哈哈 / 嘿嘿嘿 / 哼哼哼 / 吼吼吼 / 哇哇哇 / 幽怨女娃:呜呜呜",
    actors = { "BP_Monster_DaTouWaWa_HaHaHa_Sword_C", "BP_Monster_DaTouWaWa_HeiHeiHei_LingGu_C", "BP_Monster_DaTouWaWa_HengHengHeng_FengChe_C", "BP_Monster_DaTouWaWa_HouHouHou_C", "BP_Monster_DaTouWaWa_WaWaWa_Ice_C", "BP_Monster_DaTouWaWa_WuWuWu_Special_C" },
    capsules = {
      ["BP_Monster_DaTouWaWa_HaHaHa_Sword_C"] = {radius=40, height=85},
      ["BP_Monster_DaTouWaWa_HeiHeiHei_LingGu_C"] = {radius=40, height=85},
      ["BP_Monster_DaTouWaWa_HengHengHeng_FengChe_C"] = {radius=40, height=85},
      ["BP_Monster_DaTouWaWa_HouHouHou_C"] = {radius=40, height=85},
      ["BP_Monster_DaTouWaWa_WaWaWa_Ice_C"] = {radius=40, height=85},
      ["BP_Monster_DaTouWaWa_WuWuWu_Special_C"] = {radius=45.8763, height=76.9693},
    },
    armorWear = {
      ["BP_Monster_DaTouWaWa_HaHaHa_Sword_C"] = {contact=0.3},
      ["BP_Monster_DaTouWaWa_HeiHeiHei_LingGu_C"] = {contact=0.2},
      ["BP_Monster_DaTouWaWa_HengHengHeng_FengChe_C"] = {contact=0.2},
      ["BP_Monster_DaTouWaWa_HouHouHou_C"] = {contact=0.2},
      ["BP_Monster_DaTouWaWa_WaWaWa_Ice_C"] = {contact=0.3},
      ["BP_Monster_DaTouWaWa_WuWuWu_Special_C"] = {contact=0.3},
    },
    codexNames = {
      ["BP_Monster_DaTouWaWa_HaHaHa_Sword_C"] = "哈哈哈",
      ["BP_Monster_DaTouWaWa_HeiHeiHei_LingGu_C"] = "嘿嘿嘿",
      ["BP_Monster_DaTouWaWa_HengHengHeng_FengChe_C"] = "哼哼哼",
      ["BP_Monster_DaTouWaWa_HouHouHou_C"] = "吼吼吼",
      ["BP_Monster_DaTouWaWa_WaWaWa_Ice_C"] = "哇哇哇",
      ["BP_Monster_DaTouWaWa_WuWuWu_Special_C"] = "幽怨女娃:呜呜呜",
    },
    codexIcons = {
      ["BP_Monster_DaTouWaWa_HaHaHa_Sword_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_DaTouWaWa_HaHaHa_Sword_w.T_BP_Monster_DaTouWaWa_HaHaHa_Sword_w",
      ["BP_Monster_DaTouWaWa_HeiHeiHei_LingGu_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_DaTouWaWa_HeiHeiHei_LingGu_w.T_BP_Monster_DaTouWaWa_HeiHeiHei_LingGu_w",
      ["BP_Monster_DaTouWaWa_HengHengHeng_FengChe_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_DaTouWaWa_HengHengHeng_FengChe_w.T_BP_Monster_DaTouWaWa_HengHengHeng_FengChe_w",
      ["BP_Monster_DaTouWaWa_HouHouHou_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_DaTouWaWa_HouHouHou_w.T_BP_Monster_DaTouWaWa_HouHouHou_w",
      ["BP_Monster_DaTouWaWa_WaWaWa_Ice_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_DaTouWaWa_WaWaWa_Ice_w.T_BP_Monster_DaTouWaWa_WaWaWa_Ice_w",
      ["BP_Monster_DaTouWaWa_WuWuWu_Special_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_DaTouWaWa_WuWuWu_Special_w.T_BP_Monster_DaTouWaWa_WuWuWu_Special_w",
    },
    remnantClasses = {
      ["/PBZCombatAsset/ActorData/Mobs/DaTouWaWa/BP_Monster_DaTouWaWa_HaHaHa_Sword.BP_Monster_DaTouWaWa_HaHaHa_Sword_C"] = "哈哈哈",
      ["/PBZCombatAsset/ActorData/Mobs/DaTouWaWa/BP_Monster_DaTouWaWa_HeiHeiHei_LingGu.BP_Monster_DaTouWaWa_HeiHeiHei_LingGu_C"] = "嘿嘿嘿",
      ["/PBZCombatAsset/ActorData/Mobs/DaTouWaWa/BP_Monster_DaTouWaWa_HengHengHeng_FengChe.BP_Monster_DaTouWaWa_HengHengHeng_FengChe_C"] = "哼哼哼",
      ["/PBZCombatAsset/ActorData/Mobs/DaTouWaWa/BP_Monster_DaTouWaWa_HouHouHou.BP_Monster_DaTouWaWa_HouHouHou_C"] = "吼吼吼",
      ["/PBZCombatAsset/ActorData/Mobs/DaTouWaWa/BP_Monster_DaTouWaWa_WaWaWa_Ice.BP_Monster_DaTouWaWa_WaWaWa_Ice_C"] = "哇哇哇",
      ["/PBZCombatAsset/ActorData/Mobs/DaTouWaWa/BP_Monster_DaTouWaWa_WuWuWu_Special.BP_Monster_DaTouWaWa_WuWuWu_Special_C"] = "幽怨女娃:呜呜呜",
    },
    trainerRegions = {
      ["BP_Monster_DaTouWaWa_HaHaHa_Sword_C"] = "PangZhen",
      ["BP_Monster_DaTouWaWa_HeiHeiHei_LingGu_C"] = "PangZhen",
      ["BP_Monster_DaTouWaWa_HengHengHeng_FengChe_C"] = "PangZhen",
      ["BP_Monster_DaTouWaWa_HouHouHou_C"] = "HouJie",
      ["BP_Monster_DaTouWaWa_WaWaWa_Ice_C"] = "FuJiZhiLin",
      ["BP_Monster_DaTouWaWa_WuWuWu_Special_C"] = "XiMeng",
    },
    hpBase = 1100,
    variantHp = {
      ["BP_Monster_DaTouWaWa_HeiHeiHei_LingGu_C"] = 800.0,
      ["BP_Monster_DaTouWaWa_HouHouHou_C"] = 500.0,
      ["BP_Monster_DaTouWaWa_WuWuWu_Special_C"] = 1000.0,
    },
    qiBase = 800.0,
    variantQi = {
      ["BP_Monster_DaTouWaWa_HeiHeiHei_LingGu_C"] = 500.0,
      ["BP_Monster_DaTouWaWa_HouHouHou_C"] = 400.0,
      ["BP_Monster_DaTouWaWa_WuWuWu_Special_C"] = 1000.0,
    },
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 1000.0,
    displayAsset = "/HuaShira/Characters/Monster/DaTouWaWa/HaHaHa/HaHaHa.HaHaHa",
    idlePose = "/HuaShira/Characters/Monster/DaTouWaWa/HaHaHa/Anim/HaHaHa_Battle_Idle.HaHaHa_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r", asset="/HuaShira/Characters/Monster/DaTouWaWa/HaHaHa/Weapon/HaHaHa_Weapon.HaHaHa_Weapon", parent="body", socket="weapon_r" },
      },
      {
        { name="weapon_r", asset="/HuaShira/Characters/Monster/DaTouWaWa/HeiHeiHei/Weapon/HeiHeiHei_Weapon.HeiHeiHei_Weapon", parent="body", socket="weapon_r" },
      },
      {
        { name="weapon_r", asset="/HuaShira/Characters/Monster/DaTouWaWa/HengHengHeng/Weapon/HengHengHeng_Weapon.HengHengHeng_Weapon", parent="body", socket="weapon_r", rotation={ Pitch=0, Yaw=90, Roll=0 } },
      },
      {
      },
    },
    weaponSet = 1,
    variantWeaponSet = {
      ["BP_Monster_DaTouWaWa_HeiHeiHei_LingGu_C"] = 2,
      ["BP_Monster_DaTouWaWa_HengHengHeng_FengChe_C"] = 3,
      ["BP_Monster_DaTouWaWa_HouHouHou_C"] = 4,
      ["BP_Monster_DaTouWaWa_WaWaWa_Ice_C"] = 4,
      ["BP_Monster_DaTouWaWa_WuWuWu_Special_C"] = 4,
    },
    variants = {
      ["BP_Monster_DaTouWaWa_HeiHeiHei_LingGu_C"] = {
        idlePose = "/HuaShira/Characters/Monster/DaTouWaWa/HeiHeiHei/Anim/HeiHeiHei_Battle_Idle.HeiHeiHei_Battle_Idle",
        moves = {
          { name = "头槌跑路", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.5, duration = 2.5, impactSeconds = 0.933, pose = {asset="/HuaShira/Characters/Monster/DaTouWaWa/HeiHeiHei/Anim/HeiHeiHei_Attack_03.HeiHeiHei_Attack_03", start=0.653, impact=0.933, finish=1.193}, shieldImpact = "contact", hitWindows = {0.9328,1.3037} },
        },
      },
      ["BP_Monster_DaTouWaWa_HengHengHeng_FengChe_C"] = {
        idlePose = "/HuaShira/Characters/Monster/DaTouWaWa/HengHengHeng/Anim/HengHengHeng_Battle_Idle.HengHengHeng_Battle_Idle",
        moves = {
          { name = "转圈圈攻击", kind = "special", mult = 0.8, pressure = 0.8, weight = 999, costShare = 0.3, duration = 4.67, impactSeconds = 0.032, pose = {asset="/HuaShira/Characters/Monster/DaTouWaWa/HengHengHeng/Anim/HengHengHeng_Skill_03_Loop.HengHengHeng_Skill_03_Loop", start=0.000, impact=0.032, finish=0.292}, shieldImpact = "contact", hitWindows = {0.0322,0.9678} },
          { name = "冲锋攻击", kind = "special", mult = 0.2, pressure = 0.2, weight = 999, costShare = 0.1, duration = 4.33, impactSeconds = 0.02, pose = {asset="/HuaShira/Characters/Monster/DaTouWaWa/HengHengHeng/Anim/HengHengHeng_Skill_04_Loop.HengHengHeng_Skill_04_Loop", start=0.000, impact=0.020, finish=0.280}, shieldImpact = "contact", hitWindows = {0.0204,0.7757} },
        },
      },
      ["BP_Monster_DaTouWaWa_HouHouHou_C"] = {
        displayAsset = "/HuaShira/Characters/Monster/DaTouWaWa/HouHouHou/HouHouHou.HouHouHou",
        displayParts = {
        },
        idlePose = "/HuaShira/Characters/Monster/DaTouWaWa/HouHouHou/Anim/HouHouHou_Battle_Idle.HouHouHou_Battle_Idle",
        moves = {
          { name = "S03-三连砍", kind = "special", mult = 0.8, pressure = 0.8, weight = 150, costShare = 0.1, duration = 4.67, impactSeconds = 0.656, pose = {asset="/HuaShira/Characters/Monster/DaTouWaWa/HouHouHou/Anim/HouHouHou_Skill_03.HouHouHou_Skill_03", start=0.376, impact=0.656, finish=0.916}, shieldImpact = "contact", hitWindows = {0.6559,0.9040,1.5365,1.7846,2.2073,2.4553} },
          { name = "S04-冲锋！", kind = "special", mult = 0.4, pressure = 0.4, weight = 100, costShare = 0.1, duration = 3.33, impactSeconds = 0.598, pose = {asset="/HuaShira/Characters/Monster/DaTouWaWa/HouHouHou/Anim/HouHouHou_Skill_04.HouHouHou_Skill_04", start=0.318, impact=0.598, finish=0.858}, shieldImpact = "contact", hitWindows = {0.5980,1.5819} },
        },
      },
      ["BP_Monster_DaTouWaWa_WaWaWa_Ice_C"] = {
        displayAsset = "/HuaShira/Characters/Monster/DaTouWaWa/WaWaWa/WaWaWa.WaWaWa",
        displayParts = {
        },
        idlePose = "/HuaShira/Characters/Monster/DaTouWaWa/WaWaWa/Anim/WaWaWa_Battle_Idle.WaWaWa_Battle_Idle",
        moves = {
          { name = "连续腿", kind = "normal", mult = 0.8, pressure = 0.8, weight = 150, costShare = 0, duration = 5.07, impactSeconds = 0.974, pose = {asset="/HuaShira/Characters/Monster/DaTouWaWa/WaWaWa/Anim/WaWaWa_Attack_03.WaWaWa_Attack_03", start=0.694, impact=0.974, finish=1.234}, shieldImpact = "contact", travelCm = 38.06, hitWindows = {0.9742,1.2287,2.0612,2.3273} },
          { name = "雷欧飞踢", kind = "special", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0.5, duration = 4.75, impactSeconds = 0.923, pose = {asset="/HuaShira/Characters/Monster/DaTouWaWa/WaWaWa/Anim/WaWaWa_SpecialSkill_01.WaWaWa_SpecialSkill_01", start=0.643, impact=0.923, finish=1.183}, shieldImpact = "contact", travelCm = 48.05, hitWindows = {0.9229,1.1168,1.9379,2.1319} },
          { name = "跳跃冲拳", kind = "special", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0.5, duration = 5.8, impactSeconds = 1.296, pose = {asset="/HuaShira/Characters/Monster/DaTouWaWa/WaWaWa/Anim/WaWaWa_SpecialSkill_02.WaWaWa_SpecialSkill_02", start=1.016, impact=1.296, finish=1.556}, shieldImpact = "contact", travelCm = 55.62, hitWindows = {1.2964,1.4903,3.2985,3.4924} },
          { name = "踢腿碰瓷摔", kind = "special", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0.5, duration = 6.5, impactSeconds = 0.735, pose = {asset="/HuaShira/Characters/Monster/DaTouWaWa/WaWaWa/Anim/WaWaWa_Skill_02.WaWaWa_Skill_02", start=0.455, impact=0.735, finish=0.995}, shieldImpact = "contact", travelCm = 36.47, hitWindows = {0.7346,1.0946} },
        },
      },
      ["BP_Monster_DaTouWaWa_WuWuWu_Special_C"] = {
        appearance = { offset={ X=0, Y=0, Z=-1.03074 } },
        displayAsset = "/HuaShira/Characters/Monster/DaTouWaWa/WuWuWu/WuWuWu.WuWuWu",
        displayParts = {
        },
        idlePose = "/HuaShira/Characters/Monster/DaTouWaWa/WuWuWu/Anim/WuWuWu_Battle_Idle.WuWuWu_Battle_Idle",
        moves = {
          { name = "飞踢", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 2.63, impactSeconds = 0.677, pose = {asset="/HuaShira/Characters/Monster/DaTouWaWa/WuWuWu/Anim/WuWuWu_Attack_04.WuWuWu_Attack_04", start=0.397, impact=0.677, finish=0.937}, shieldImpact = "contact", hitWindows = {0.6774,0.9266} },
          { name = "2连击", kind = "special", mult = 0.5, pressure = 0.5, weight = 100, costShare = 0.2, duration = 3.33, impactSeconds = 0.837, pose = {asset="/HuaShira/Characters/Monster/DaTouWaWa/WuWuWu/Anim/WuWuWu_Attack_03.WuWuWu_Attack_03", start=0.557, impact=0.837, finish=1.097}, shieldImpact = "contact", hitWindows = {0.8374,1.0159,1.3870,1.5977} },
          { name = "冲刺乱抓", kind = "special", mult = 0.5, pressure = 0.5, weight = 100, costShare = 0.2, duration = 3.47, impactSeconds = 0.32, pose = {asset="/HuaShira/Characters/Monster/DaTouWaWa/WuWuWu/Anim/WuWuWu_Attack_02.WuWuWu_Attack_02", start=0.040, impact=0.320, finish=0.580}, shieldImpact = "contact", hitWindows = {0.3202,1.6302} },
        },
      },
    },
    moves = {
      { name = "三连砍", kind = "normal", mult = 0.8, pressure = 0.8, weight = 150, costShare = 0, duration = 4.73, impactSeconds = 1.073, pose = {asset="/HuaShira/Characters/Monster/DaTouWaWa/HaHaHa/Anim/HaHaHa_Attack_02.HaHaHa_Attack_02", start=0.793, impact=1.073, finish=1.333}, shieldImpact = "contact", hitWindows = {1.0734,1.3513,1.7419,2.0199,2.4076,2.6856} },
      { name = "二连砍", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 3.87, impactSeconds = 0.945, pose = {asset="/HuaShira/Characters/Monster/DaTouWaWa/HaHaHa/Anim/RTG/RTG_HAHAHA_SpecialAttack_04.RTG_HAHAHA_SpecialAttack_04", start=1.365, impact=1.645, finish=1.905}, shieldImpact = "contact", hitWindows = {0.9446,1.0246,1.6857,1.7657} },
      { name = "跑重砍", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 4.2, impactSeconds = 1.995, pose = {asset="/HuaShira/Characters/Monster/DaTouWaWa/HaHaHa/Anim/RTG/RTG_HAHAHA_SpecialAttack_07.RTG_HAHAHA_SpecialAttack_07", start=1.715, impact=1.995, finish=2.255}, shieldImpact = "contact", hitWindows = {1.9949,2.1149} },
      { name = "翻滚突进攻击", kind = "special", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0.3, duration = 3.53, impactSeconds = 1.723, pose = {asset="/HuaShira/Characters/Monster/DaTouWaWa/HaHaHa/Anim/HaHaHa_Attack_01.HaHaHa_Attack_01", start=1.443, impact=1.723, finish=1.983}, shieldImpact = "contact", hitWindows = {1.7225,2.0005} },
    },
  },
  ["DangHui"] = {
    name = "操偶师：荡秽",
    actors = { "BP_Monster_DangHui_ToCenter_C", "BP_Monster_Danghui_C", "BP_Monster_Danghui_StuntDouble_C" },
    capsules = {
      ["BP_Monster_Danghui_C"] = {radius=72, height=144},
      ["BP_Monster_Danghui_StuntDouble_C"] = {radius=72, height=144},
    },
    armorWear = {
      ["BP_Monster_Danghui_C"] = {contact=0.2},
      ["BP_Monster_Danghui_StuntDouble_C"] = {contact=0.2},
    },
    lightningResistances = {
      ["BP_Monster_Danghui_C"] = {damage=0.3},
      ["BP_Monster_Danghui_StuntDouble_C"] = {damage=0.3},
    },
    codexIcons = {
      ["BP_Monster_Danghui_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_Danghui_w.T_BP_Monster_Danghui_w",
    },
    hpBase = 12000,
    variantHp = {
      ["BP_Monster_Danghui_StuntDouble_C"] = 4000.0,
    },
    qiBase = 2400.0,
    variantQi = {
      ["BP_Monster_DangHui_ToCenter_C"] = 0,
      ["BP_Monster_Danghui_StuntDouble_C"] = 1700.0,
    },
    pressureBase = 100.0,
    variantPressure = {
      ["BP_Monster_DangHui_ToCenter_C"] = 0,
    },
    attackBase = 100.0,
    variantAttack = {
      ["BP_Monster_DangHui_ToCenter_C"] = 0,
    },
    inflictionBase = 1200.0,
    variantInfliction = {
      ["BP_Monster_DangHui_ToCenter_C"] = 0,
    },
    displayAsset = "/HuaShira/Characters/EliteMonster/DangHui/skinParts/DangHui_Body.DangHui_Body",
    idlePose = "/HuaShira/Characters/EliteMonster/DangHui/Anim/DangHui_Battle_Idle.DangHui_Battle_Idle",
    displayParts = {
      { name="meshhead", asset="/HuaShira/Characters/EliteMonster/DangHui/skinParts/DangHui_Head.DangHui_Head", parent="body" },
    },
    moves = {
      { name = "协同连击-召唤2人-蓝眼", kind = "normal", mult = 1.1, pressure = 1.1, weight = 100, costShare = 0, duration = 4.93, impactSeconds = 2.88, pose = {asset="/HuaShira/Characters/EliteMonster/DangHui/Anim/DangHui_Skill_03.DangHui_Skill_03", start=2.600, impact=2.880, finish=3.140}, shieldImpact = "contact", hitWindows = {2.8797,2.9499} },
      { name = "6连游泳-红眼", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 6.67, impactSeconds = 1.917, pose = {asset="/HuaShira/Characters/EliteMonster/DangHui/Anim/DangHui_Skill_04.DangHui_Skill_04", start=1.637, impact=1.917, finish=2.177}, shieldImpact = "contact", hitWindows = {1.9172,2.0694,2.4262,2.5703,2.7241,2.8842,3.0237,3.1100,3.2589,3.3307,4.2796,4.4244} },
      { name = "4连后撤-蓝眼-反击", kind = "special", mult = 0.6, pressure = 0.6, weight = 100, costShare = 0.3, duration = 5.1, impactSeconds = 0.982, pose = {asset="/HuaShira/Characters/EliteMonster/DangHui/Anim/DangHui_Skill_02.DangHui_Skill_02", start=0.702, impact=0.982, finish=1.242}, shieldImpact = "contact", hitWindows = {0.9823,1.1461,1.4084,1.5722,1.8998,2.0418,2.4585,2.5665} },
      { name = "协同连击-召唤3人-红眼", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 5.17, impactSeconds = 1.688, pose = {asset="/HuaShira/Characters/EliteMonster/DangHui/Anim/DangHui_Skill_12.DangHui_Skill_12", start=1.408, impact=1.688, finish=1.948}, shieldImpact = "contact", hitWindows = {1.6882,1.7391} },
    },
  },
  ["FeiZei"] = {
    name = "飞贼",
    actors = { "BP_Monster_FeiZei_Normal_C", "BP_Monster_FeiZei_NiShuiZei_C", "BP_Monster_FeiZei_ZongHuoZei_C" },
    armorWear = {
      ["BP_Monster_FeiZei_NiShuiZei_C"] = {contact=0.2},
      ["BP_Monster_FeiZei_Normal_C"] = {contact=0.2},
      ["BP_Monster_FeiZei_ZongHuoZei_C"] = {contact=0.2},
    },
    frostResistances = {
      ["BP_Monster_FeiZei_NiShuiZei_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_FeiZei_Normal_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_FeiZei_ZongHuoZei_C"] = {ice=-0.16, duration=-0.16},
    },
    lightningResistances = {
      ["BP_Monster_FeiZei_NiShuiZei_C"] = {damage=-0.16},
      ["BP_Monster_FeiZei_Normal_C"] = {damage=0.3},
      ["BP_Monster_FeiZei_ZongHuoZei_C"] = {damage=0.3},
    },
    poisonResistances = {
      ["BP_Monster_FeiZei_NiShuiZei_C"] = {damage=0.3, buildup=0.3},
      ["BP_Monster_FeiZei_Normal_C"] = {damage=-0.3, buildup=-0.3},
      ["BP_Monster_FeiZei_ZongHuoZei_C"] = {damage=0.3, buildup=0.3},
    },
    codexNames = {
      ["BP_Monster_FeiZei_NiShuiZei_C"] = "溺水贼",
      ["BP_Monster_FeiZei_Normal_C"] = "飞贼",
      ["BP_Monster_FeiZei_ZongHuoZei_C"] = "火蒺藜飞贼",
    },
    codexIcons = {
      ["BP_Monster_FeiZei_NiShuiZei_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_FeiZei_NiShuiZei_w.T_BP_Monster_FeiZei_NiShuiZei_w",
      ["BP_Monster_FeiZei_Normal_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_FeiZei_Normal_w.T_BP_Monster_FeiZei_Normal_w",
      ["BP_Monster_FeiZei_ZongHuoZei_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_FeiZei_ZongHuoZei_w.T_BP_Monster_FeiZei_ZongHuoZei_w",
    },
    remnantClasses = {
      ["/PBZCombatAsset/ActorData/Mobs/FeiZei/BP_Monster_FeiZei_NiShuiZei.BP_Monster_FeiZei_NiShuiZei_C"] = "溺水贼",
      ["/PBZCombatAsset/ActorData/Mobs/FeiZei/BP_Monster_FeiZei_Normal.BP_Monster_FeiZei_Normal_C"] = "飞贼",
      ["/PBZCombatAsset/ActorData/Mobs/FeiZei/BP_Monster_FeiZei_ZongHuoZei.BP_Monster_FeiZei_ZongHuoZei_C"] = "火蒺藜飞贼",
    },
    trainerRegions = {
      ["BP_Monster_FeiZei_NiShuiZei_C"] = "MeiGuHu",
      ["BP_Monster_FeiZei_Normal_C"] = "FuJiZhiLin",
      ["BP_Monster_FeiZei_ZongHuoZei_C"] = "FuJiZhiLin",
    },
    hpBase = 700,
    qiBase = 500.0,
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 1000.0,
    displayAsset = "/HuaShira/Characters/Monster/FeiZei/SkinParts/FeiZei_Normal_Body.FeiZei_Normal_Body",
    idlePose = "/HuaShira/Characters/Monster/FeiZei/Anim/FeiZei/Locomotion/FeiZei_Battle_Idle.FeiZei_Battle_Idle",
    displayParts = {
      { name="CA_Male_Type_E_Cloth_01", asset="/HuaShira/Characters/ZhanZhuang/MaleTypeE/SkinParts/CA_Male_Type_E_Cloth_01.CA_Male_Type_E_Cloth_01", parent="body", cloth=true },
      { name="FeiZei_Mask", asset="/HuaShira/Characters/Monster/FeiZei/FeiZei_Mask.FeiZei_Mask", parent="body" },
      { name="meshhead", asset="/HuaShira/Characters/Monster/FeiZei/SkinParts/FeiZei_Normal_Head.FeiZei_Normal_Head", parent="body" },
      { name="weapon_r_Socket", asset="/HuaShira/Characters/Monster/FeiZei/Weapon/FeiZei_Normal_Weapon.FeiZei_Normal_Weapon", parent="body", socket="weapon_r_Socket" },
      { name="weapon_l_Socket", asset="/HuaShira/Characters/Monster/FeiZei/Weapon/FeiZei_Normal_Weapon.FeiZei_Normal_Weapon", parent="body", socket="weapon_l_Socket" },
    },
    variants = {
      ["BP_Monster_FeiZei_NiShuiZei_C"] = {
        appearance = { materials={ [1]="/Game/PBZContent/Characters/Monster/NiShuiZei/Material/MI_Monster_NishuiZei_Fabric.MI_Monster_NishuiZei_Fabric" } },
        idlePose = "/HuaShira/Characters/Monster/FeiZei/Anim/FeiZei_NiShuiZei/Locomotion/FeiZei_NiShuiZei_Battle_Idle.FeiZei_NiShuiZei_Battle_Idle",
        moves = {
          { name = "后跳飞刀", kind = "normal", mult = 0.5, pressure = 0.5, weight = 100, costShare = 0, duration = 2.8, impactSeconds = 0.538, pose = {asset="/HuaShira/Characters/Monster/FeiZei/Anim/FeiZei/Feizei_SpecialAttack_01.Feizei_SpecialAttack_01", start=0.258, impact=0.538, finish=0.798}, shieldImpact = "projectile" },
          { name = "右走5连 cd", kind = "special", mult = 0.5, pressure = 0.5, weight = 150, costShare = 0.2, duration = 4.07, impactSeconds = 0.444, pose = {asset="/HuaShira/Characters/Monster/FeiZei/Anim/FeiZei/FeiZei_SpecialAttack_05_BanBen02.FeiZei_SpecialAttack_05_BanBen02", start=0.164, impact=0.444, finish=0.704}, shieldImpact = "projectile" },
          { name = "左走双飞刀", kind = "special", mult = 0.5, pressure = 0.5, weight = 100, costShare = 0.2, duration = 3.37, impactSeconds = 0.892, pose = {asset="/HuaShira/Characters/Monster/FeiZei/Anim/FeiZei/Feizei_SpecialAttack_03_L_New.Feizei_SpecialAttack_03_L_New", start=0.612, impact=0.892, finish=1.152}, shieldImpact = "projectile" },
          { name = "前跳飞刀", kind = "normal", mult = 0.5, pressure = 0.5, weight = 100, costShare = 0, duration = 3.23, impactSeconds = 0.635, pose = {asset="/HuaShira/Characters/Monster/FeiZei/Anim/FeiZei/Feizei_SpecialAttack_02.Feizei_SpecialAttack_02", start=0.355, impact=0.635, finish=0.895}, shieldImpact = "projectile" },
        },
      },
      ["BP_Monster_FeiZei_ZongHuoZei_C"] = {
        appearance = { materials={ [1]="/Game/PBZContent/Characters/Monster/ZongHuoZei/Material/MI_Monster_ZongHuoZei_Fabric.MI_Monster_ZongHuoZei_Fabric" } },
        idlePose = "/HuaShira/Characters/Monster/FeiZei/Anim/FeiZei_ZongHuoZei/Locomotion/FeiZei_ZongHuoZei_Battle_Idle.FeiZei_ZongHuoZei_Battle_Idle",
        moves = {
          { name = "左跳丢2雷", kind = "normal", mult = 0.5, pressure = 0.5, weight = 100, costShare = 0, duration = 3.23, impactSeconds = 0.937, pose = {asset="/HuaShira/Characters/Monster/FeiZei/Anim/FeiZei_ZongHuoZei/FeiZei_ZongHuoZei_SpecialAttack_05.FeiZei_ZongHuoZei_SpecialAttack_05", start=0.657, impact=0.937, finish=1.197}, fire = 0.5, shieldImpact = "projectile" },
          { name = "丢单个雷-红眼", kind = "special", mult = 0.5, pressure = 0.5, weight = 100, costShare = 0.3, duration = 2.73, impactSeconds = 0.958, pose = {asset="/HuaShira/Characters/Monster/FeiZei/Anim/FeiZei_ZongHuoZei/FeiZei_ZongHuoZei_ThrowingGrenades.FeiZei_ZongHuoZei_ThrowingGrenades", start=0.778, impact=1.058, finish=1.318}, fire = 0.5, shieldImpact = "projectile" },
          { name = "后跳丢2雷-红眼", kind = "special", mult = 0.5, pressure = 0.5, weight = 100, costShare = 0.3, duration = 3.53, impactSeconds = 1.676, pose = {asset="/HuaShira/Characters/Monster/FeiZei/Anim/FeiZei_ZongHuoZei/FeiZei_ZongHuoZei_SpecialAttack_04.FeiZei_ZongHuoZei_SpecialAttack_04", start=1.396, impact=1.676, finish=1.936}, fire = 0.5, shieldImpact = "projectile" },
          { name = "往前丢2个雷B", kind = "normal", mult = 0.5, pressure = 0.5, weight = 100, costShare = 0, duration = 3.3, impactSeconds = 0.557, pose = {asset="/HuaShira/Characters/Monster/FeiZei/Anim/FeiZei_ZongHuoZei/FeiZei_ZongHuoZei_Attack_02.FeiZei_ZongHuoZei_Attack_02", start=0.277, impact=0.557, finish=0.817}, fire = 0.5, shieldImpact = "projectile" },
        },
      },
    },
    moves = {
      { name = "近战-4连击-蓝眼", kind = "normal", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0, duration = 3.9, impactSeconds = 0.62, pose = {asset="/HuaShira/Characters/Monster/FeiZei/Anim/FeiZei/Feizei_Attack_02.Feizei_Attack_02", start=0.536, impact=0.816, finish=2.103}, shieldImpact = "contact", travelCm = 23.46, hitWindows = {0.0000,2.7981}, contacts = {{impactSeconds=0.885, poseTime=1.033, mult=0.8, pressure=0.8, travelCm=27.26}, {impactSeconds=1.185, poseTime=1.276, mult=0.8, pressure=0.8, travelCm=101.23}, {impactSeconds=1.685, poseTime=1.697, mult=1.0, pressure=1, travelCm=251.18}, {impactSeconds=1.867, poseTime=1.843, mult=1.0, pressure=1, travelCm=262.32}} },
      { name = "近战-2连追击", kind = "special", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0.3, duration = 4.0, impactSeconds = 0.734, pose = {asset="/HuaShira/Characters/Monster/FeiZei/Anim/FeiZei/FeiZei_Attack_01_B.FeiZei_Attack_01_B", start=0.582, impact=0.862, finish=2.314}, shieldImpact = "contact", travelCm = 13.7, hitWindows = {0.0000,2.1262}, contacts = {{impactSeconds=1.498, poseTime=2.054, mult=1.0, pressure=1, travelCm=234}} },
    },
  },
  ["FemaleDoll"] = {
    name = "歌女人偶 / 冰雪歌女 / 黄金刺杀偶 / 漂浮之头 / 琴女人偶 / 冰雪琴女 / 剑盾人偶 / 铁齿伞偶 / 阴体人偶",
    actors = { "BP_Monster_FemaleDoll_GeNv_C", "BP_Monster_FemaleDoll_GeNv_Ice_C", "BP_Monster_FemaleDoll_Golden_C", "BP_Monster_FemaleDoll_Head_C", "BP_Monster_FemaleDoll_QinNv_C", "BP_Monster_FemaleDoll_QinNv_Ice_C", "BP_Monster_FemaleDoll_Sword_C", "BP_Monster_FemaleDoll_TieChiSan_C", "BP_Monster_FemaleDoll_Weaponless_C" },
    shields = {
      ["BP_Monster_FemaleDoll_Sword_C"] = {asset="/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_Sword_Shield/DefenceNormal/FemaleDoll_Sword_Shield_Defense_Start.FemaleDoll_Sword_Shield_Defense_Start", start=0, counter=0, durability=0.45, passiveClass="GA_Bandit_MonsterShield_Passive_C", shieldAsset="/HuaShira/Characters/Monster/FemaleDoll/Weapon/FemaleDoll_Weapon_Shield.FemaleDoll_Weapon_Shield"},
    },
    capsules = {
      ["BP_Monster_FemaleDoll_Golden_C"] = {radius=58.8, height=134.4},
      ["BP_Monster_FemaleDoll_Head_C"] = {radius=18.6319, height=70.6837},
      ["BP_Monster_FemaleDoll_Sword_C"] = {radius=54.6, height=124.8},
      ["BP_Monster_FemaleDoll_TieChiSan_C"] = {radius=58.8, height=134.4},
      ["BP_Monster_FemaleDoll_Weaponless_C"] = {radius=50.4, height=115.2},
    },
    armorWear = {
      ["BP_Monster_FemaleDoll_Golden_C"] = {contact=0.3},
      ["BP_Monster_FemaleDoll_Head_C"] = {contact=0.2},
      ["BP_Monster_FemaleDoll_QinNv_C"] = {contact=0.2},
      ["BP_Monster_FemaleDoll_QinNv_Ice_C"] = {contact=0.2},
      ["BP_Monster_FemaleDoll_Sword_C"] = {contact=0.3},
      ["BP_Monster_FemaleDoll_TieChiSan_C"] = {contact=0.3},
      ["BP_Monster_FemaleDoll_Weaponless_C"] = {contact=0.2},
    },
    bloodResistances = {
      ["BP_Monster_FemaleDoll_GeNv_C"] = {small=1, burst=1, nonMeat=true},
      ["BP_Monster_FemaleDoll_GeNv_Ice_C"] = {small=1, burst=1, nonMeat=true},
      ["BP_Monster_FemaleDoll_Golden_C"] = {small=1, burst=1, nonMeat=true},
      ["BP_Monster_FemaleDoll_Head_C"] = {small=1, burst=1, nonMeat=true},
      ["BP_Monster_FemaleDoll_QinNv_C"] = {small=1, burst=1, nonMeat=true},
      ["BP_Monster_FemaleDoll_QinNv_Ice_C"] = {small=1, burst=1, nonMeat=true},
      ["BP_Monster_FemaleDoll_Sword_C"] = {small=1, burst=1, nonMeat=true},
      ["BP_Monster_FemaleDoll_TieChiSan_C"] = {small=1, burst=1, nonMeat=true},
      ["BP_Monster_FemaleDoll_Weaponless_C"] = {small=1, burst=1, nonMeat=true},
    },
    frostResistances = {
      ["BP_Monster_FemaleDoll_GeNv_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_FemaleDoll_GeNv_Ice_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_FemaleDoll_Golden_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_FemaleDoll_Head_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_FemaleDoll_QinNv_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_FemaleDoll_QinNv_Ice_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_FemaleDoll_Sword_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_FemaleDoll_TieChiSan_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_FemaleDoll_Weaponless_C"] = {ice=0.3, duration=0.3},
    },
    lightningResistances = {
      ["BP_Monster_FemaleDoll_GeNv_C"] = {damage=-0.16},
      ["BP_Monster_FemaleDoll_GeNv_Ice_C"] = {damage=-0.16},
      ["BP_Monster_FemaleDoll_Golden_C"] = {damage=1},
      ["BP_Monster_FemaleDoll_Head_C"] = {damage=-0.16},
      ["BP_Monster_FemaleDoll_QinNv_C"] = {damage=-0.16},
      ["BP_Monster_FemaleDoll_QinNv_Ice_C"] = {damage=-0.16},
      ["BP_Monster_FemaleDoll_Sword_C"] = {damage=-0.16},
      ["BP_Monster_FemaleDoll_TieChiSan_C"] = {damage=-0.16},
      ["BP_Monster_FemaleDoll_Weaponless_C"] = {damage=-0.16},
    },
    poisonResistances = {
      ["BP_Monster_FemaleDoll_GeNv_C"] = {damage=1, buildup=1},
      ["BP_Monster_FemaleDoll_GeNv_Ice_C"] = {damage=1, buildup=1},
      ["BP_Monster_FemaleDoll_Golden_C"] = {damage=1, buildup=1},
      ["BP_Monster_FemaleDoll_Head_C"] = {damage=1, buildup=1},
      ["BP_Monster_FemaleDoll_QinNv_C"] = {damage=1, buildup=1},
      ["BP_Monster_FemaleDoll_QinNv_Ice_C"] = {damage=1, buildup=1},
      ["BP_Monster_FemaleDoll_Sword_C"] = {damage=1, buildup=1},
      ["BP_Monster_FemaleDoll_TieChiSan_C"] = {damage=1, buildup=1},
      ["BP_Monster_FemaleDoll_Weaponless_C"] = {damage=1, buildup=1},
    },
    codexNames = {
      ["BP_Monster_FemaleDoll_GeNv_C"] = "歌女人偶",
      ["BP_Monster_FemaleDoll_GeNv_Ice_C"] = "冰雪歌女",
      ["BP_Monster_FemaleDoll_Golden_C"] = "黄金刺杀偶",
      ["BP_Monster_FemaleDoll_Head_C"] = "漂浮之头",
      ["BP_Monster_FemaleDoll_QinNv_C"] = "琴女人偶",
      ["BP_Monster_FemaleDoll_QinNv_Ice_C"] = "冰雪琴女",
      ["BP_Monster_FemaleDoll_Sword_C"] = "剑盾人偶",
      ["BP_Monster_FemaleDoll_TieChiSan_C"] = "铁齿伞偶",
      ["BP_Monster_FemaleDoll_Weaponless_C"] = "阴体人偶",
    },
    codexIcons = {
      ["BP_Monster_FemaleDoll_GeNv_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_FemaleDoll_GeNv_w.T_BP_Monster_FemaleDoll_GeNv_w",
      ["BP_Monster_FemaleDoll_GeNv_Ice_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_FemaleDoll_GeNv_Ice_w.T_BP_Monster_FemaleDoll_GeNv_Ice_w",
      ["BP_Monster_FemaleDoll_Golden_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_FemaleDoll_Golden_w.T_BP_Monster_FemaleDoll_Golden_w",
      ["BP_Monster_FemaleDoll_Head_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_FemaleDoll_Head_w.T_BP_Monster_FemaleDoll_Head_w",
      ["BP_Monster_FemaleDoll_QinNv_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_FemaleDoll_QinNv_w.T_BP_Monster_FemaleDoll_QinNv_w",
      ["BP_Monster_FemaleDoll_QinNv_Ice_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_FemaleDoll_QinNv_Ice_w.T_BP_Monster_FemaleDoll_QinNv_Ice_w",
      ["BP_Monster_FemaleDoll_Sword_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_FemaleDoll_Sword_w.T_BP_Monster_FemaleDoll_Sword_w",
      ["BP_Monster_FemaleDoll_TieChiSan_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_FemaleDoll_TieChiSan_w.T_BP_Monster_FemaleDoll_TieChiSan_w",
      ["BP_Monster_FemaleDoll_Weaponless_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_FemaleDoll_Weaponless_w.T_BP_Monster_FemaleDoll_Weaponless_w",
    },
    remnantClasses = {
      ["/PBZCombatAsset/ActorData/Mobs/FemaleDoll/BP_Monster_FemaleDoll_GeNv.BP_Monster_FemaleDoll_GeNv_C"] = "歌女人偶",
      ["/PBZCombatAsset/ActorData/Mobs/FemaleDoll/BP_Monster_FemaleDoll_GeNv_Ice.BP_Monster_FemaleDoll_GeNv_Ice_C"] = "冰雪歌女",
      ["/PBZCombatAsset/ActorData/Mobs/FemaleDoll/BP_Monster_FemaleDoll_Golden.BP_Monster_FemaleDoll_Golden_C"] = "黄金刺杀偶",
      ["/PBZCombatAsset/ActorData/Mobs/FemaleDoll/BP_Monster_FemaleDoll_Head.BP_Monster_FemaleDoll_Head_C"] = "漂浮之头",
      ["/PBZCombatAsset/ActorData/Mobs/FemaleDoll/BP_Monster_FemaleDoll_QinNv.BP_Monster_FemaleDoll_QinNv_C"] = "琴女人偶",
      ["/PBZCombatAsset/ActorData/Mobs/FemaleDoll/BP_Monster_FemaleDoll_QinNv_Ice.BP_Monster_FemaleDoll_QinNv_Ice_C"] = "冰雪琴女",
      ["/PBZCombatAsset/ActorData/Mobs/FemaleDoll/BP_Monster_FemaleDoll_Sword.BP_Monster_FemaleDoll_Sword_C"] = "剑盾人偶",
      ["/PBZCombatAsset/ActorData/Mobs/FemaleDoll/BP_Monster_FemaleDoll_TieChiSan.BP_Monster_FemaleDoll_TieChiSan_C"] = "铁齿伞偶",
      ["/PBZCombatAsset/ActorData/Mobs/FemaleDoll/BP_Monster_FemaleDoll_Weaponless.BP_Monster_FemaleDoll_Weaponless_C"] = "阴体人偶",
    },
    trainerRegions = {
      ["BP_Monster_FemaleDoll_GeNv_C"] = "PangZhen",
      ["BP_Monster_FemaleDoll_GeNv_Ice_C"] = "MeiGuHu",
      ["BP_Monster_FemaleDoll_Golden_C"] = "XiMeng",
      ["BP_Monster_FemaleDoll_Head_C"] = "XiMeng",
      ["BP_Monster_FemaleDoll_QinNv_C"] = "PangZhen",
      ["BP_Monster_FemaleDoll_QinNv_Ice_C"] = "MeiGuHu",
      ["BP_Monster_FemaleDoll_Sword_C"] = "LuJiaCun",
      ["BP_Monster_FemaleDoll_TieChiSan_C"] = "XiMeng",
      ["BP_Monster_FemaleDoll_Weaponless_C"] = "LuJiaCun",
    },
    hpBase = 700,
    variantHp = {
      ["BP_Monster_FemaleDoll_Golden_C"] = 1700.0,
      ["BP_Monster_FemaleDoll_Head_C"] = 250.0,
      ["BP_Monster_FemaleDoll_QinNv_C"] = 500.0,
      ["BP_Monster_FemaleDoll_QinNv_Ice_C"] = 500.0,
      ["BP_Monster_FemaleDoll_Sword_C"] = 1700.0,
      ["BP_Monster_FemaleDoll_TieChiSan_C"] = 1750.0,
      ["BP_Monster_FemaleDoll_Weaponless_C"] = 1100.0,
    },
    qiBase = 800.0,
    variantQi = {
      ["BP_Monster_FemaleDoll_Golden_C"] = 1100.0,
      ["BP_Monster_FemaleDoll_Head_C"] = 200.0,
      ["BP_Monster_FemaleDoll_QinNv_C"] = 400.0,
      ["BP_Monster_FemaleDoll_QinNv_Ice_C"] = 400.0,
      ["BP_Monster_FemaleDoll_Sword_C"] = 1100.0,
      ["BP_Monster_FemaleDoll_TieChiSan_C"] = 1100.0,
    },
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 1000.0,
    variantInfliction = {
      ["BP_Monster_FemaleDoll_Golden_C"] = 1200.0,
    },
    displayAsset = "/HuaShira/Characters/Monster/FemaleDoll/SkinParts/FemaleDoll_GeNv_Body.FemaleDoll_GeNv_Body",
    idlePose = "/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_GeNv/FemaleDoll_GeNv_Battle_Idle.FemaleDoll_GeNv_Battle_Idle",
    weaponSets = {
      {
      },
      {
        { name="weapon_r", asset="/HuaShira/Characters/EliteMonster/YanQianSui/Weapon/YanQianSui_Weapon.YanQianSui_Weapon", parent="body", socket="weapon_r" },
      },
      {
        { name="weapon_r", asset="/HuaShira/Characters/Monster/FemaleDoll/Weapon/FemaleDoll_Weapon_Sword.FemaleDoll_Weapon_Sword", parent="body", socket="weapon_r", materials={ [0]="/Game/PBZContent/Characters/Monster/Renou_Monster/RenOu_Weapon/Materals/MI_Monster_FemaleDoll_HalfDoll_Weapon_Stand.MI_Monster_FemaleDoll_HalfDoll_Weapon_Stand" } },
        { name="weapon_l", asset="/HuaShira/Characters/Monster/FemaleDoll/Weapon/FemaleDoll_Weapon_Shield.FemaleDoll_Weapon_Shield", parent="body", socket="weapon_l", materials={ [0]="/Game/PBZContent/Characters/Monster/Renou_Monster/RenOu_Weapon/Materals/MI_Monster_FemaleDoll_HalfDoll_Weapon_Stand.MI_Monster_FemaleDoll_HalfDoll_Weapon_Stand" } },
      },
      {
        { name="weapon_r", asset="/HuaShira/Characters/Monster/FemaleDoll/Weapon/FemaleDoll_Weapon_TieChiSan.FemaleDoll_Weapon_TieChiSan", parent="body", socket="weapon_r" },
      },
    },
    weaponSet = 1,
    variantWeaponSet = {
      ["BP_Monster_FemaleDoll_QinNv_C"] = 2,
      ["BP_Monster_FemaleDoll_QinNv_Ice_C"] = 2,
      ["BP_Monster_FemaleDoll_Sword_C"] = 3,
      ["BP_Monster_FemaleDoll_TieChiSan_C"] = 4,
    },
    displayParts = {
      { name="CA_FemaleDoll_GeNv_Cloth02", asset="/HuaShira/Characters/Monster/FemaleDoll/SkinParts/CA_FemaleDoll_GeNv_Cloth02.CA_FemaleDoll_GeNv_Cloth02", parent="body", cloth=true },
      { name="CA_FemaleDoll_GeNv_Cloth01", asset="/HuaShira/Characters/Monster/FemaleDoll/SkinParts/CA_FemaleDoll_GeNv_Cloth01.CA_FemaleDoll_GeNv_Cloth01", parent="body", cloth=true },
    },
    variants = {
      ["BP_Monster_FemaleDoll_GeNv_Ice_C"] = {
        appearance = { materials={ [0]="/Game/PBZContent/Characters/Monster/Renou_Monster/FemaleDoll_GeNv/Material/MI_Monster_FemaleDoll_GeNv_Body_UDIM.MI_Monster_FemaleDoll_GeNv_Body_UDIM", [1]="/Game/PBZContent/Characters/Monster/Renou_Monster/FemaleDoll_GeNv/Material/MI_Monster_FemaleDoll_BingXueGeNv_Cloth.MI_Monster_FemaleDoll_BingXueGeNv_Cloth", [2]="/Game/PBZContent/Characters/Monster/Renou_Monster/FemaleDoll_GeNv/Material/MI_Monster_FemaleDoll_BingXueGeNv_Hair_02.MI_Monster_FemaleDoll_BingXueGeNv_Hair_02" } },
        displayParts = {
          { name="CA_FemaleDoll_GeNv_Cloth02", asset="/HuaShira/Characters/Monster/FemaleDoll/SkinParts/CA_FemaleDoll_GeNv_Cloth02.CA_FemaleDoll_GeNv_Cloth02", parent="body", cloth=true, materials={ [0]="/Game/PBZContent/Characters/Monster/Renou_Monster/FemaleDoll_GeNv/Material/MI_Monster_FemaleDoll_BingXueGeNv_Cloth.MI_Monster_FemaleDoll_BingXueGeNv_Cloth" } },
          { name="CA_FemaleDoll_GeNv_Cloth01", asset="/HuaShira/Characters/Monster/FemaleDoll/SkinParts/CA_FemaleDoll_GeNv_Cloth01.CA_FemaleDoll_GeNv_Cloth01", parent="body", cloth=true, materials={ [0]="/Game/PBZContent/Characters/Monster/Renou_Monster/FemaleDoll_GeNv/Material/MI_Monster_FemaleDoll_BingXueGeNv_Cloth.MI_Monster_FemaleDoll_BingXueGeNv_Cloth" } },
        },
        idlePose = "/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_GeNv/FemaleDoll_GeNv_Battle_Idle.FemaleDoll_GeNv_Battle_Idle",
        moves = {
          { name = "歌女 · 技能 · 02", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 4.0, impactSeconds = 0.827, pose = {asset="/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_GeNv/FemaleDoll_GeNv_Skill_02.FemaleDoll_GeNv_Skill_02", start=0.547, impact=0.827, finish=1.087}, shieldImpact = "contact", hitWindows = {0.8273,0.9677,1.0056,1.1460} },
          { name = "歌女 · 特殊攻击 · 03", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 3.87, impactSeconds = 0.604, pose = {asset="/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_GeNv/FemaleDoll_GeNv_Attack_03.FemaleDoll_GeNv_Attack_03", start=0.324, impact=0.604, finish=0.864}, shieldImpact = "contact", hitWindows = {0.6039,0.7771,1.1006,1.2410,1.4389,1.5792,1.7180,1.8583,2.2513,2.3917} },
          { name = "歌女 · 重攻击 · 01", kind = "special", mult = 0.5, pressure = 0.5, weight = 100, costShare = 0.4, duration = 2.73, impactSeconds = 0.967, pose = {asset="/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_GeNv/FemaleDoll_GeNv_Attack_04.FemaleDoll_GeNv_Attack_04", start=0.687, impact=0.967, finish=1.227}, shieldImpact = "contact", hitWindows = {0.9669,1.1926} },
          { name = "歌女 · 技能 · 01", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 4.47, impactSeconds = 0.856, pose = {asset="/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_GeNv/FemaleDoll_GeNv_Skill_01.FemaleDoll_GeNv_Skill_01", start=0.576, impact=0.856, finish=1.116}, shieldImpact = "contact", hitWindows = {0.8559,0.9962,1.5874,2.5635} },
        },
      },
      ["BP_Monster_FemaleDoll_Golden_C"] = {
        appearance = { scale={ X=1.4, Y=1.4, Z=1.4 } },
        displayAsset = "/HuaShira/Characters/Monster/FemaleDoll/FemaleDoll_Golden.FemaleDoll_Golden",
        displayParts = {
          { name="Lightning_L", asset="/PBZVFXPack/VFX/BattleFX/Doll/NS_FemaleDoll_LightningWeapon_401.NS_FemaleDoll_LightningWeapon_401", parent="body", effect=true, socket="lowerarm_twist_01_l", location={ X=30.71429, Y=0.7142857, Z=6.428571 }, scale3D={ X=1.8, Y=1.8, Z=1.8 }, rotation={ Pitch=90, Yaw=0, Roll=0 } },
          { name="Lightning_R", asset="/PBZVFXPack/VFX/BattleFX/Doll/NS_FemaleDoll_LightningWeapon_401.NS_FemaleDoll_LightningWeapon_401", parent="body", effect=true, socket="lowerarm_twist_01_r", location={ X=-30, Y=-0.7142858, Z=-4.285714 }, scale3D={ X=1.8, Y=1.8, Z=1.8 }, rotation={ Pitch=90, Yaw=1.311382e-09, Roll=-3.047189e-15 } },
          { name="Lightning_L1", asset="/PBZVFXPack/VFX/BattleFX/Doll/NS_FemaleDoll_LightningWeapon_401.NS_FemaleDoll_LightningWeapon_401", parent="body", effect=true, socket="lowerarm_twist_01_l", location={ X=30.71429, Y=0.714286, Z=-2.142858 }, scale3D={ X=1.8, Y=1.8, Z=1.8 }, rotation={ Pitch=90, Yaw=0, Roll=0 } },
          { name="Lightning_R1", asset="/PBZVFXPack/VFX/BattleFX/Doll/NS_FemaleDoll_LightningWeapon_401.NS_FemaleDoll_LightningWeapon_401", parent="body", effect=true, socket="lowerarm_twist_01_r", location={ X=-30, Y=-0.714286, Z=2.857143 }, scale3D={ X=1.8, Y=1.8, Z=1.8 }, rotation={ Pitch=90, Yaw=0, Roll=0 } },
        },
        idlePose = "/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_Golden/FemaleDoll_Golden_Battle_Idle.FemaleDoll_Golden_Battle_Idle",
        moves = {
          { name = "超长大旋风", kind = "normal", mult = 0.6, pressure = 0.6, weight = 100, costShare = 0, duration = 3.47, impactSeconds = 0.676, pose = {asset="/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_Golden/FemaleDoll_Golden_Attack_03.FemaleDoll_Golden_Attack_03", start=0.396, impact=0.676, finish=0.936}, shieldImpact = "contact", hitWindows = {0.6760,1.0040,1.4483,2.2124} },
          { name = "特殊攻击 前冲踢腿", kind = "special", mult = 1.0, pressure = 1.2, weight = 100, costShare = 0.3, duration = 3.37, impactSeconds = 1.308, pose = {asset="/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_Normal/FemaleDoll_Normal_Skill_01.FemaleDoll_Normal_Skill_01", start=1.028, impact=1.308, finish=1.568}, lightning = 0.3, electrified = 1, shieldImpact = "contact", hitWindows = {1.3081,1.4976} },
          { name = "飞身下戳+后撤发波", kind = "special", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0.4, duration = 4.07, impactSeconds = 0.538, pose = {asset="/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_Golden/FemaleDoll_Golden_Skill_02.FemaleDoll_Golden_Skill_02", start=0.258, impact=0.538, finish=0.798}, shieldImpact = "contact", hitWindows = {0.5384,0.6969,1.0639,1.1694,1.7647,1.8703,1.9649,2.0704,2.2423,2.3929} },
          { name = "特殊攻击 左闪攻击", kind = "special", mult = 0.6, pressure = 0.6, weight = 100, costShare = 0.3, duration = 4.43, impactSeconds = 0.372, pose = {asset="/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_Golden/FemaleDoll_Golden_Skill_04_L.FemaleDoll_Golden_Skill_04_L", start=0.092, impact=0.372, finish=0.632}, shieldImpact = "contact", hitWindows = {0.3721,0.5287,0.6662,0.7718,1.1482,1.2091,2.3792,2.4848} },
        },
      },
      ["BP_Monster_FemaleDoll_Head_C"] = {
        appearance = { offset={ X=-5.415026e-13, Y=-5.656484e-08, Z=116.204 }, scale={ X=2, Y=2, Z=2 } },
        displayAsset = "/HuaShira/Characters/Monster/FemaleDoll/FemaleDoll_Normal_Head.FemaleDoll_Normal_Head",
        displayParts = {
          { name="Head", asset="/PBZVFXPack/VFX/BattleFX/Vessel_Elder/NS_Vessel_Elder_Fire_301.NS_Vessel_Elder_Fire_301", parent="body", effect=true, socket="root", location={ X=0.5, Y=-3.5, Z=8.5 }, scale3D={ X=0.5, Y=0.5, Z=0.5 } },
        },
        idlePose = "/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_Normal_Head/FemaleDoll_Normal_Head_Battle_Idle.FemaleDoll_Normal_Head_Battle_Idle",
        moves = {
          { name = "长尖叫-不可阻挡", kind = "normal", mult = 0.3, pressure = 0.3, weight = 100, costShare = 0, duration = 3.7, impactSeconds = 0.445, pose = {asset="/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_Normal_Head/FemaleDoll_Normal_Head_Skill_02.FemaleDoll_Normal_Head_Skill_02", start=0.165, impact=0.445, finish=0.705}, shieldImpact = "contact", hitWindows = {0.4446,1.4596,1.8884,2.9034} },
          { name = "大范围吼-不可阻挡", kind = "normal", mult = 0.3, pressure = 0.3, weight = 50, costShare = 0, duration = 2.2, impactSeconds = 0.445, pose = {asset="/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_Normal_Head/FemaleDoll_Normal_Head_Skill_03.FemaleDoll_Normal_Head_Skill_03", start=0.165, impact=0.445, finish=0.705}, shieldImpact = "contact", hitWindows = {0.4446,1.3860} },
        },
      },
      ["BP_Monster_FemaleDoll_QinNv_C"] = {
        appearance = { materials={ [1]="/Game/PBZContent/Characters/Monster/Renou_Monster/FemaleDoll_WuNv/Material/MI_Monster_FemaleDoll_WuNv_Cloth_UDIM.MI_Monster_FemaleDoll_WuNv_Cloth_UDIM", [2]="/Game/PBZContent/Characters/Monster/Renou_Monster/FemaleDoll_GeNv/Material/MI_Monster_FemaleDoll_GeNv_Hair.MI_Monster_FemaleDoll_GeNv_Hair" } },
        displayAsset = "/HuaShira/Characters/Monster/FemaleDoll/SkinParts/FemaleDoll_QinNv_Body.FemaleDoll_QinNv_Body",
        displayParts = {
          { name="CA_FemaleDoll_QinNv_Cloth02", asset="/HuaShira/Characters/Monster/FemaleDoll/SkinParts/CA_FemaleDoll_QinNv_Cloth02.CA_FemaleDoll_QinNv_Cloth02", parent="body", cloth=true },
          { name="CA_FemaleDoll_QinNv_Cloth01", asset="/HuaShira/Characters/Monster/FemaleDoll/SkinParts/CA_FemaleDoll_QinNv_Cloth01.CA_FemaleDoll_QinNv_Cloth01", parent="body", cloth=true },
        },
        idlePose = "/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_QinNv/FemaleDoll_QinNv_Battle_Idle.FemaleDoll_QinNv_Battle_Idle",
        moves = {
          { name = "琴女 · 远程攻击 · 02", kind = "normal", mult = 1.0, pressure = 1.5, weight = 100, costShare = 0, duration = 1.89, impactSeconds = 0.482, pose = {asset="/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_QinNv/FemaleDoll_QinNv_Attack_05.FemaleDoll_QinNv_Attack_05", start=0.202, impact=0.482, finish=0.742}, shieldImpact = "projectile", hitWindows = {0.4816,0.5477} },
          { name = "琴女 · 远程攻击 · 03", kind = "special", mult = 1.0, pressure = 1.5, weight = 100, costShare = 0.3, duration = 3.53, impactSeconds = 0.202, pose = {asset="/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_QinNv/FemaleDoll_QinNv_Attack_06.FemaleDoll_QinNv_Attack_06", start=0.000, impact=0.202, finish=0.462}, shieldImpact = "projectile", hitWindows = {0.2023,0.2691,0.9344,1.0349,1.3433,1.4073} },
          { name = "琴女 · 技能 · 03", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 4.92, impactSeconds = 0.819, pose = {asset="/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_QinNv/FemaleDoll_QinNv_Attack_03.FemaleDoll_QinNv_Attack_03", start=0.553, impact=0.833, finish=1.093}, shieldImpact = "contact", hitWindows = {0.8186,1.0971,1.6525,1.8742,2.8852,3.1783} },
          { name = "琴女 · 技能 · 02", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 7.12, impactSeconds = 0.916, pose = {asset="/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_QinNv/FemaleDoll_QinNv_Attack_02_BanBen1.FemaleDoll_QinNv_Attack_02_BanBen1", start=0.650, impact=0.930, finish=1.190}, shieldImpact = "contact", hitWindows = {0.9163,1.3398,2.2084,2.4301,2.8102,3.0319,3.8666,3.9000} },
        },
      },
      ["BP_Monster_FemaleDoll_QinNv_Ice_C"] = {
        appearance = { materials={ [1]="/Game/PBZContent/Characters/Monster/Renou_Monster/FemaleDoll_GeNv/Material/MI_Monster_FemaleDoll_BingXueGeNv_Cloth.MI_Monster_FemaleDoll_BingXueGeNv_Cloth", [2]="/Game/PBZContent/Characters/Monster/Renou_Monster/FemaleDoll_GeNv/Material/MI_Monster_FemaleDoll_BingXueGeNv_Hair_02.MI_Monster_FemaleDoll_BingXueGeNv_Hair_02" } },
        displayAsset = "/HuaShira/Characters/Monster/FemaleDoll/SkinParts/FemaleDoll_QinNv_Body.FemaleDoll_QinNv_Body",
        displayParts = {
          { name="CA_FemaleDoll_QinNv_Cloth02", asset="/HuaShira/Characters/Monster/FemaleDoll/SkinParts/CA_FemaleDoll_QinNv_Cloth02.CA_FemaleDoll_QinNv_Cloth02", parent="body", cloth=true, materials={ [0]="/Game/PBZContent/Characters/Monster/Renou_Monster/FemaleDoll_GeNv/Material/MI_Monster_FemaleDoll_BingXueGeNv_Cloth.MI_Monster_FemaleDoll_BingXueGeNv_Cloth" } },
          { name="CA_FemaleDoll_QinNv_Cloth01", asset="/HuaShira/Characters/Monster/FemaleDoll/SkinParts/CA_FemaleDoll_QinNv_Cloth01.CA_FemaleDoll_QinNv_Cloth01", parent="body", cloth=true, materials={ [0]="/Game/PBZContent/Characters/Monster/Renou_Monster/FemaleDoll_GeNv/Material/MI_Monster_FemaleDoll_BingXueGeNv_Cloth.MI_Monster_FemaleDoll_BingXueGeNv_Cloth" } },
        },
        idlePose = "/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_QinNv/FemaleDoll_QinNv_Battle_Idle.FemaleDoll_QinNv_Battle_Idle",
        moves = {
          { name = "琴女 · 远程攻击 · 02", kind = "normal", mult = 1.0, pressure = 1.5, weight = 100, costShare = 0, duration = 1.89, impactSeconds = 0.482, pose = {asset="/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_QinNv/FemaleDoll_QinNv_Attack_05.FemaleDoll_QinNv_Attack_05", start=0.202, impact=0.482, finish=0.742}, shieldImpact = "projectile", hitWindows = {0.4816,0.5477} },
          { name = "琴女 · 远程攻击 · 03", kind = "special", mult = 1.0, pressure = 1.5, weight = 100, costShare = 0.3, duration = 3.53, impactSeconds = 0.202, pose = {asset="/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_QinNv/FemaleDoll_QinNv_Attack_06.FemaleDoll_QinNv_Attack_06", start=0.000, impact=0.202, finish=0.462}, shieldImpact = "projectile", hitWindows = {0.2023,0.2691,0.9344,1.0349,1.3433,1.4073} },
          { name = "琴女 · 技能 · 03", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 4.92, impactSeconds = 0.819, pose = {asset="/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_QinNv/FemaleDoll_QinNv_Attack_03.FemaleDoll_QinNv_Attack_03", start=0.553, impact=0.833, finish=1.093}, shieldImpact = "contact", hitWindows = {0.8186,1.0971,1.6525,1.8742,2.8852,3.1783} },
          { name = "琴女 · 技能 · 02", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 7.12, impactSeconds = 0.916, pose = {asset="/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_QinNv/FemaleDoll_QinNv_Attack_02_BanBen1.FemaleDoll_QinNv_Attack_02_BanBen1", start=0.650, impact=0.930, finish=1.190}, shieldImpact = "contact", hitWindows = {0.9163,1.3398,2.2084,2.4301,2.8102,3.0319,3.8666,3.9000} },
        },
      },
      ["BP_Monster_FemaleDoll_Sword_C"] = {
        appearance = { scale={ X=1.3, Y=1.3, Z=1.3 } },
        displayAsset = "/HuaShira/Characters/Monster/FemaleDoll/FemaleDoll_Normal_FullSkin.FemaleDoll_Normal_FullSkin",
        displayParts = {
        },
        idlePose = "/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_Sword_Shield/FemaleDoll_Sword_Battle_Idle.FemaleDoll_Sword_Battle_Idle",
        moves = {
          { name = "GP-派生蓝眼", kind = "normal", mult = 1.1, pressure = 1.1, weight = 150, costShare = 0, duration = 1.3, impactSeconds = 0.523, pose = {asset="/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_Sword_Shield/FemaleDoll_Sword_Shield_Counter.FemaleDoll_Sword_Shield_Counter", start=0.243, impact=0.523, finish=0.783}, shieldImpact = "contact", hitWindows = {0.5229,0.6737} },
          { name = "2连击-仅剑", kind = "special", mult = 0.8, pressure = 0.8, weight = 150, costShare = 0.3, duration = 3.73, impactSeconds = 0.882, pose = {asset="/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_Sword_Shield/FemaleDoll_Sword_Shield_Attack_02.FemaleDoll_Sword_Shield_Attack_02", start=0.602, impact=0.882, finish=1.142}, shieldImpact = "contact", hitWindows = {0.8822,0.9878,1.3918,1.4842} },
          { name = "2连击02-带盾", kind = "special", mult = 0.8, pressure = 0.8, weight = 150, costShare = 0.3, duration = 4.3, impactSeconds = 1.018, pose = {asset="/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_Sword_Shield/FemaleDoll_Sword_Shield_Attack_03.FemaleDoll_Sword_Shield_Attack_03", start=0.738, impact=1.018, finish=1.278}, shieldImpact = "contact", hitWindows = {1.0177,1.1233,1.5994,1.7729} },
          { name = "GP-派生蓝眼-溪谷教学限定", kind = "normal", mult = 1.1, pressure = 1.1, weight = 150, costShare = 0, duration = 1.3, impactSeconds = 0.564, pose = {asset="/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_Sword_Shield/FemaleDoll_Sword_Shield_Counter.FemaleDoll_Sword_Shield_Counter", start=0.284, impact=0.564, finish=0.824}, shieldImpact = "contact", hitWindows = {0.5641,0.7149} },
        },
      },
      ["BP_Monster_FemaleDoll_TieChiSan_C"] = {
        appearance = { scale={ X=1.4, Y=1.4, Z=1.4 } },
        displayAsset = "/HuaShira/Characters/Monster/FemaleDoll/FemaleDoll_TieChiSan.FemaleDoll_TieChiSan",
        displayParts = {
        },
        idlePose = { asset="/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_TieChiSan/FemaleDoll_TieChiSan_Battle_Idle.FemaleDoll_TieChiSan_Battle_Idle", bodyRig="/HuaShira/Characters/Monster/FemaleDoll/FemaleDoll_TieChiSan_Skeleton.FemaleDoll_TieChiSan_Skeleton", sourceRig="/HuaShira/Characters/Monster/FemaleDoll/FemaleDoll_Normal_FullDoll_Skeleton.FemaleDoll_Normal_FullDoll_Skeleton" },
        moves = {
          { name = "铁齿伞 · 技能 · 01 · A分支", kind = "normal", mult = 0.3, pressure = 0.3, weight = 100, costShare = 0, duration = 3.0, impactSeconds = 0.764, pose = {asset="/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_TieChiSan/FemaleDoll_TieChiSan_Attack_01_A.FemaleDoll_TieChiSan_Attack_01_A", start=0.484, impact=0.764, finish=1.024, bodyRig="/HuaShira/Characters/Monster/FemaleDoll/FemaleDoll_TieChiSan_Skeleton.FemaleDoll_TieChiSan_Skeleton", sourceRig="/HuaShira/Characters/Monster/FemaleDoll/FemaleDoll_Normal_FullDoll_Skeleton.FemaleDoll_Normal_FullDoll_Skeleton"}, shieldImpact = "contact", hitWindows = {0.7636,0.9136} },
          { name = "铁齿伞 · 特殊攻击 · 01", kind = "special", mult = 0.3, pressure = 0.3, weight = 100, costShare = 0.4, duration = 4.62, impactSeconds = 0.61, pose = {asset="/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_TieChiSan/FemaleDoll_TieChiSan_Skill_01.FemaleDoll_TieChiSan_Skill_01", start=0.330, impact=0.610, finish=0.870, bodyRig="/HuaShira/Characters/Monster/FemaleDoll/FemaleDoll_TieChiSan_Skeleton.FemaleDoll_TieChiSan_Skeleton", sourceRig="/HuaShira/Characters/Monster/FemaleDoll/FemaleDoll_Normal_FullDoll_Skeleton.FemaleDoll_Normal_FullDoll_Skeleton"}, shieldImpact = "contact", hitWindows = {0.6104,0.8908,1.7515,1.8480,2.0620,2.2789,2.6373,2.7338} },
          { name = "铁齿伞 · 技能 · 01", kind = "special", mult = 0.3, pressure = 0.3, weight = 100, costShare = 0.2, duration = 4.67, impactSeconds = 0.764, pose = {asset="/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_TieChiSan/FemaleDoll_TieChiSan_Attack_01.FemaleDoll_TieChiSan_Attack_01", start=0.484, impact=0.764, finish=1.024, bodyRig="/HuaShira/Characters/Monster/FemaleDoll/FemaleDoll_TieChiSan_Skeleton.FemaleDoll_TieChiSan_Skeleton", sourceRig="/HuaShira/Characters/Monster/FemaleDoll/FemaleDoll_Normal_FullDoll_Skeleton.FemaleDoll_Normal_FullDoll_Skeleton"}, shieldImpact = "contact", hitWindows = {0.7636,0.9136,1.3031,1.5664,2.2567,2.4471} },
          { name = "铁齿伞 · 特殊攻击 · 02 · 新版", kind = "special", mult = 0.3, pressure = 0.3, weight = 100, costShare = 0.5, duration = 4.73, impactSeconds = 1.419, pose = {asset="/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_TieChiSan/FemaleDoll_TieChiSan_Skill_04.FemaleDoll_TieChiSan_Skill_04", start=1.139, impact=1.419, finish=1.679, bodyRig="/HuaShira/Characters/Monster/FemaleDoll/FemaleDoll_TieChiSan_Skeleton.FemaleDoll_TieChiSan_Skeleton", sourceRig="/HuaShira/Characters/Monster/FemaleDoll/FemaleDoll_Normal_FullDoll_Skeleton.FemaleDoll_Normal_FullDoll_Skeleton"}, shieldImpact = "contact", hitWindows = {1.4193,1.6998} },
        },
      },
      ["BP_Monster_FemaleDoll_Weaponless_C"] = {
        appearance = { scale={ X=1.2, Y=1.2, Z=1.2 } },
        displayAsset = "/HuaShira/Characters/Monster/FemaleDoll/FemaleDoll_Normal_FullSkin.FemaleDoll_Normal_FullSkin",
        displayParts = {
        },
        idlePose = "/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_Normal/FemaleDoll_Normal_Battle_idle.FemaleDoll_Normal_Battle_idle",
        moves = {
          { name = "前踢", kind = "normal", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0, duration = 4.5, impactSeconds = 1.21, pose = {asset="/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_Normal/FemaleDoll_Normal_Skill_04_F.FemaleDoll_Normal_Skill_04_F", start=0.930, impact=1.210, finish=1.470}, shieldImpact = "contact", hitWindows = {1.2104,1.5544} },
          { name = "腿砸-红眼", kind = "special", mult = 1.1, pressure = 1.1, weight = 200, costShare = 0.3, duration = 3.92, impactSeconds = 0.63, pose = {asset="/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_Normal/FemaleDoll_Normal_HeavyAttack_01.FemaleDoll_Normal_HeavyAttack_01", start=0.350, impact=0.630, finish=0.890}, shieldImpact = "contact", hitWindows = {0.6300,0.8631} },
          { name = "前冲月轮踢", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 3.37, impactSeconds = 1.308, pose = {asset="/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_Normal/FemaleDoll_Normal_Skill_01.FemaleDoll_Normal_Skill_01", start=1.028, impact=1.308, finish=1.568}, shieldImpact = "contact", hitWindows = {1.3081,1.4976} },
          { name = "3连击-蓝眼", kind = "special", mult = 0.5, pressure = 0.5, weight = 100, costShare = 0.2, duration = 3.93, impactSeconds = 0.6, pose = {asset="/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_Normal/FemaleDoll_Normal_SpecialAttack_04.FemaleDoll_Normal_SpecialAttack_04", start=0.320, impact=0.600, finish=0.860}, shieldImpact = "contact", hitWindows = {0.5996,0.7496,1.7984,2.0177} },
        },
      },
    },
    moves = {
      { name = "歌女 · 技能 · 02", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 4.0, impactSeconds = 0.827, pose = {asset="/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_GeNv/FemaleDoll_GeNv_Skill_02.FemaleDoll_GeNv_Skill_02", start=0.547, impact=0.827, finish=1.087}, shieldImpact = "contact", hitWindows = {0.8273,0.9677,1.0056,1.1460} },
      { name = "歌女 · 特殊攻击 · 03", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 3.87, impactSeconds = 0.604, pose = {asset="/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_GeNv/FemaleDoll_GeNv_Attack_03.FemaleDoll_GeNv_Attack_03", start=0.324, impact=0.604, finish=0.864}, shieldImpact = "contact", hitWindows = {0.6039,0.7771,1.1006,1.2410,1.4389,1.5792,1.7180,1.8583,2.2513,2.3917} },
      { name = "歌女 · 重攻击 · 01", kind = "special", mult = 0.5, pressure = 0.5, weight = 100, costShare = 0.4, duration = 2.73, impactSeconds = 0.967, pose = {asset="/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_GeNv/FemaleDoll_GeNv_Attack_04.FemaleDoll_GeNv_Attack_04", start=0.687, impact=0.967, finish=1.227}, shieldImpact = "contact", hitWindows = {0.9669,1.1926} },
      { name = "歌女 · 技能 · 01", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 4.47, impactSeconds = 0.856, pose = {asset="/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_GeNv/FemaleDoll_GeNv_Skill_01.FemaleDoll_GeNv_Skill_01", start=0.576, impact=0.856, finish=1.116}, shieldImpact = "contact", hitWindows = {0.8559,0.9962,1.5874,2.5635} },
    },
  },
  ["FengXueDaoKe"] = {
    name = "风雪刀客",
    actors = { "BP_Monster_FengXueDaoKe_C", "BP_Monster_FengXueDaoKe_NPC_C" },
    capsules = {
      ["BP_Monster_FengXueDaoKe_C"] = {radius=70, height=160},
      ["BP_Monster_FengXueDaoKe_NPC_C"] = {radius=70, height=160},
    },
    armorWear = {
      ["BP_Monster_FengXueDaoKe_C"] = {contact=0.3},
      ["BP_Monster_FengXueDaoKe_NPC_C"] = {contact=0.3},
    },
    bloodResistances = {
      ["BP_Monster_FengXueDaoKe_C"] = {small=0.3, burst=0.3},
    },
    frostResistances = {
      ["BP_Monster_FengXueDaoKe_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_FengXueDaoKe_NPC_C"] = {ice=1, duration=1},
    },
    poisonResistances = {
      ["BP_Monster_FengXueDaoKe_C"] = {damage=0.3, buildup=0.3},
      ["BP_Monster_FengXueDaoKe_NPC_C"] = {damage=-0.16, buildup=-0.16},
    },
    codexIcons = {
      ["BP_Monster_FengXueDaoKe_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_FengXueDaoKe_w.T_BP_Monster_FengXueDaoKe_w",
    },
    hpBase = 12000,
    variantHp = {
      ["BP_Monster_FengXueDaoKe_NPC_C"] = 8000.0,
    },
    qiBase = 3000.0,
    variantQi = {
      ["BP_Monster_FengXueDaoKe_NPC_C"] = 2400.0,
    },
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/EliteBoss/FengXueDaoKe/SkinParts/FengXueDaoke_Body.FengXueDaoke_Body",
    idlePose = "/HuaShira/Characters/EliteBoss/FengXueDaoKe/Anim/FengXueDaoKe_Battle_Idle.FengXueDaoKe_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/EliteBoss/FengXueDaoKe/Weapon/FengXueDaoKe_Weapon.FengXueDaoKe_Weapon", parent="body", socket="weapon_r_Socket" },
      },
    },
    displayParts = {
      { name="CA_FengXueDaoKe_Cloth01", asset="/HuaShira/Characters/EliteBoss/FengXueDaoKe/SkinParts/CA_fengxuedaoke_cloth01.CA_fengxuedaoke_cloth01", parent="body", cloth=true },
      { name="CA_FengXueDaoKe_Cloth02", asset="/HuaShira/Characters/EliteBoss/FengXueDaoKe/SkinParts/CA_fengxuedaoke_cloth02.CA_fengxuedaoke_cloth02", parent="body", cloth=true },
      { name="CA_FengXueDaoKe_Cloth03", asset="/HuaShira/Characters/EliteBoss/FengXueDaoKe/SkinParts/CA_fengxuedaoke_cloth03.CA_fengxuedaoke_cloth03", parent="body", cloth=true },
      { name="CA_FengXueDaoKe_Hair", asset="/HuaShira/Characters/EliteBoss/FengXueDaoKe/SkinParts/CA_fengxuedaoke_Hair.CA_fengxuedaoke_Hair", parent="body", cloth=true },
      { name="meshhead", asset="/HuaShira/Characters/EliteBoss/FengXueDaoKe/SkinParts/FengXueDaoKe_Head.FengXueDaoKe_Head", parent="body" },
    },
    moves = {
      { name = "转身重斩", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 1.92, impactSeconds = 0.71, pose = {asset="/HuaShira/Characters/EliteBoss/FengXueDaoKe/Anim/FengXueDaoKe_Attack_03_A.FengXueDaoKe_Attack_03_A", start=0.430, impact=0.710, finish=0.970}, shieldImpact = "contact", hitWindows = {0.7102,0.8094} },
      { name = "冲刺跳斩（右侧", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 2.8, impactSeconds = 1.586, pose = {asset="/HuaShira/Characters/EliteBoss/FengXueDaoKe/Anim/FengXueDaoKe_Skill_03_R.FengXueDaoKe_Skill_03_R", start=1.306, impact=1.586, finish=1.846}, shieldImpact = "contact", hitWindows = {1.5860,1.7131} },
      { name = "后撤突刺", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 2.9, impactSeconds = 1.701, pose = {asset="/HuaShira/Characters/EliteBoss/FengXueDaoKe/Anim/FengXueDaoKe_Skill_04.FengXueDaoKe_Skill_04", start=1.421, impact=1.701, finish=1.961}, shieldImpact = "contact", hitWindows = {1.7005,1.9803} },
      { name = "二连顶刀", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 2.92, impactSeconds = 0.629, pose = {asset="/HuaShira/Characters/EliteBoss/FengXueDaoKe/Anim/FengXueDaoKe_Attack_04_A.FengXueDaoKe_Attack_04_A", start=0.349, impact=0.629, finish=0.889}, shieldImpact = "contact", hitWindows = {0.6288,0.6938,1.4322,1.5139} },
    },
  },
  ["HuWei"] = {
    name = "雷铳鬼差",
    actors = { "BP_Monster_HuWei_C" },
    bloodResistances = {
      ["BP_Monster_HuWei_C"] = {small=0.3, burst=0.3},
    },
    lightningResistances = {
      ["BP_Monster_HuWei_C"] = {damage=-0.16},
    },
    poisonResistances = {
      ["BP_Monster_HuWei_C"] = {damage=0.3, buildup=0.3},
    },
    codexIcons = {
      ["BP_Monster_HuWei_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_HuWei_w.T_BP_Monster_HuWei_w",
    },
    remnantClasses = {
      ["/PBZCombatAsset/ActorData/Mobs/HuWei/BP_Monster_HuWei.BP_Monster_HuWei_C"] = "雷铳鬼差",
    },
    trainerRegions = {
      ["BP_Monster_HuWei_C"] = "HouJie",
    },
    hpBase = 600,
    qiBase = 500.0,
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 1000.0,
    displayAsset = "/HuaShira/Characters/EliteMonster/HuWei/SkinParts/HuWei_Body.HuWei_Body",
    idlePose = "/HuaShira/Characters/EliteMonster/HuWei/Anim/HuWei_Battle_Idle.HuWei_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r", asset="/HuaShira/Characters/EliteMonster/HuWei/Weapon/LeiHuang_Weapon.LeiHuang_Weapon", parent="body", socket="weapon_r" },
      },
    },
    displayParts = {
      { name="CA_LeiMing_Cloth01", asset="/HuaShira/Characters/EliteMonster/HuWei/SkinParts/CA_LeiMing_Cloth01.CA_LeiMing_Cloth01", parent="body", cloth=true },
    },
    moves = {
      { name = "普通-左走扫射", kind = "normal", mult = 0.25, pressure = 0.25, weight = 100, costShare = 0, duration = 3.1, impactSeconds = 0, pose = {asset="/HuaShira/Characters/EliteMonster/HuWei/Anim/HuWei_Attack_02_End.HuWei_Attack_02_End", start=0.000, impact=0.000, finish=0.260}, shieldImpact = "projectile", hitWindows = {0.0000,0.6606,0.6660,1.6685,1.6703,2.7497} },
      { name = "近战蹬腿接戳-命中接跳劈", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 3.67, impactSeconds = 1.04, pose = {asset="/HuaShira/Characters/EliteMonster/HuWei/Anim/HuWei_Attack_06_B.HuWei_Attack_06_B", start=0.760, impact=1.040, finish=1.300}, shieldImpact = "contact", hitWindows = {1.0405,1.2445} },
      { name = "近战挥击-命中接追击", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 5.0, impactSeconds = 0.793, pose = {asset="/HuaShira/Characters/EliteMonster/HuWei/Anim/HuWei_Attack_07_B.HuWei_Attack_07_B", start=0.513, impact=0.793, finish=1.053}, shieldImpact = "contact", hitWindows = {0.7934,0.9174} },
      { name = "普通-后走扫射", kind = "normal", mult = 0.25, pressure = 0.25, weight = 100, costShare = 0, duration = 3.6, impactSeconds = 0, pose = {asset="/HuaShira/Characters/EliteMonster/HuWei/Anim/HuWei_Attack_05_End.HuWei_Attack_05_End", start=0.000, impact=0.000, finish=0.260}, shieldImpact = "projectile", hitWindows = {0.0000,3.1276} },
    },
  },
  ["HuaQianXiao"] = {
    name = "剑痴：花千笑",
    actors = { "BP_Monster_HuaQianXIao_C" },
    capsules = {
      ["BP_Monster_HuaQianXIao_C"] = {radius=60, height=120},
    },
    armorWear = {
      ["BP_Monster_HuaQianXIao_C"] = {contact=0.3},
    },
    bloodResistances = {
      ["BP_Monster_HuaQianXIao_C"] = {small=0.3},
    },
    lightningResistances = {
      ["BP_Monster_HuaQianXIao_C"] = {damage=-0.16},
    },
    poisonResistances = {
      ["BP_Monster_HuaQianXIao_C"] = {damage=0.3, buildup=0.3},
    },
    codexIcons = {
      ["BP_Monster_HuaQianXIao_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_HuaQianXIao_w.T_BP_Monster_HuaQianXIao_w",
    },
    hpBase = 9000,
    qiBase = 2400.0,
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/EliteMonster/HuaQianXiao/SkinParts/HuaQianXiao_Body.HuaQianXiao_Body",
    idlePose = "/HuaShira/Characters/EliteMonster/HuaQianXiao/Anim/HuaQianXiao_Battle_Idle.HuaQianXiao_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r", asset="/HuaShira/Characters/EliteMonster/HuaQianXiao/Weapon/HuaQianXiao_Weapon.HuaQianXiao_Weapon", parent="body", socket="weapon_r" },
      },
    },
    displayParts = {
      { name="meshhead", asset="/HuaShira/Characters/EliteMonster/HuaQianXiao/SkinParts/HuaQianXiao_Head.HuaQianXiao_Head", parent="body" },
      { name="meshcloth_00", asset="/HuaShira/Characters/EliteMonster/HuaQianXiao/SkinParts/HuaQianXiao_Cloth.HuaQianXiao_Cloth", parent="body" },
      { name="meshhead_Hat", asset="/HuaShira/Characters/EliteMonster/HuaQianXiao/SkinParts/HuaQianXiao_Head_Hat.HuaQianXiao_Head_Hat", parent="body" },
    },
    moves = {
      { name = "飞剑二连", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 3.52, impactSeconds = 0.501, pose = {asset="/HuaShira/Characters/EliteMonster/HuaQianXiao/Anim/HuaQianXiao_Attack_03_A.HuaQianXiao_Attack_03_A", start=0.221, impact=0.501, finish=0.761}, shieldImpact = "contact", hitWindows = {0.5015,0.6063,0.7167,0.8353,1.1421,1.3012,1.4850,1.5779} },
      { name = "剑前冲", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 3.67, impactSeconds = 0.956, pose = {asset="/HuaShira/Characters/EliteMonster/HuaQianXiao/Anim/RTG/Attack/HuaQianXiao_Awake_Attack_ABB.HuaQianXiao_Awake_Attack_ABB", start=0.676, impact=0.956, finish=1.216}, shieldImpact = "contact", hitWindows = {0.9558,1.1695} },
      { name = "飞剑牵制发波", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 4.4, impactSeconds = 1.57, pose = {asset="/HuaShira/Characters/EliteMonster/HuaQianXiao/Anim/HuaQianXiao_Attack_03_B.HuaQianXiao_Attack_03_B", start=1.290, impact=1.570, finish=1.830}, shieldImpact = "contact", hitWindows = {1.5702,1.7201} },
      { name = "左闪攻击", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.2, duration = 5.83, impactSeconds = 0.923, pose = {asset="/HuaShira/Characters/EliteMonster/HuaQianXiao/Anim/HuaQianXiao_SpecialAttack_01_L.HuaQianXiao_SpecialAttack_01_L", start=0.643, impact=0.923, finish=1.183}, shieldImpact = "contact", hitWindows = {0.9230,1.2117,1.2794,1.3127,1.6890,1.9777,1.9817,2.0151,2.4474,2.5442} },
    },
  },
  ["HuoTongRen"] = {
    name = "活金人.拳 / 活金人.刀 / 活金人.棍 / 活铁人.拳 / 活铁人.刀 / 活铁人.棍 / 活铜人.拳",
    actors = { "BP_Monster_HuoJinRen_Fist_Summon_C", "BP_Monster_HuoJinRen_JiuHuanDao_Summon_C", "BP_Monster_HuoJinRen_TongGun_Summon_C", "BP_Monster_HuoTongRen_C", "BP_Monster_HuoTongRen_Base_C", "BP_Monster_HuoTongRen_Fist_NPCHelper_LuJiaCun_001_C", "BP_Monster_HuoTongRen_Fist_Summon_C", "BP_Monster_HuoJinRen_Fist_ForBiHai_C", "BP_Monster_HuoJinRen_JiuHuanDao_ForBiHai_C", "BP_Monster_HuoJinRen_TongGun_ForBiHai_C", "BP_Monster_HuoTieRen_Fist_ForBiHai_C", "BP_Monster_HuoTieRen_JiuHuanDao_ForBiHai_C", "BP_Monster_HuoTongRen_Fist_ForBiHai_C", "BP_Monster_HuoJinRen_Fist_C", "BP_Monster_HuoJinRen_JiuHuanDao_C", "BP_Monster_HuoJinRen_TongGun_C", "BP_Monster_HuoTieRen_Fist_C", "BP_Monster_HuoTieRen_jiuHuanDao_C", "BP_Monster_HuoTieRen_TongGun_C", "BP_Monster_HuoTongRen_Fist_C", "BP_Monster_HuoTongRen_jiuHuanDao_C", "BP_Monster_HuoTongRen_TongGun_C" },
    armorWear = {
      ["BP_Monster_HuoJinRen_Fist_C"] = {contact=7},
      ["BP_Monster_HuoJinRen_Fist_ForBiHai_C"] = {contact=7},
      ["BP_Monster_HuoJinRen_Fist_Summon_C"] = {contact=7},
      ["BP_Monster_HuoJinRen_JiuHuanDao_C"] = {contact=0.3},
      ["BP_Monster_HuoJinRen_JiuHuanDao_ForBiHai_C"] = {contact=0.3},
      ["BP_Monster_HuoJinRen_JiuHuanDao_Summon_C"] = {contact=0.3},
      ["BP_Monster_HuoJinRen_TongGun_C"] = {contact=3},
      ["BP_Monster_HuoJinRen_TongGun_ForBiHai_C"] = {contact=3},
      ["BP_Monster_HuoJinRen_TongGun_Summon_C"] = {contact=3},
      ["BP_Monster_HuoTieRen_Fist_C"] = {contact=7},
      ["BP_Monster_HuoTieRen_Fist_ForBiHai_C"] = {contact=7},
      ["BP_Monster_HuoTieRen_JiuHuanDao_ForBiHai_C"] = {contact=0.3},
      ["BP_Monster_HuoTieRen_TongGun_C"] = {contact=3},
      ["BP_Monster_HuoTieRen_jiuHuanDao_C"] = {contact=0.3},
      ["BP_Monster_HuoTongRen_Fist_C"] = {contact=7},
      ["BP_Monster_HuoTongRen_Fist_ForBiHai_C"] = {contact=7},
      ["BP_Monster_HuoTongRen_Fist_NPCHelper_LuJiaCun_001_C"] = {contact=7},
      ["BP_Monster_HuoTongRen_Fist_Summon_C"] = {contact=7},
      ["BP_Monster_HuoTongRen_TongGun_C"] = {contact=3},
      ["BP_Monster_HuoTongRen_jiuHuanDao_C"] = {contact=0.3},
    },
    frostResistances = {
      ["BP_Monster_HuoJinRen_Fist_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_HuoJinRen_Fist_ForBiHai_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_HuoJinRen_Fist_Summon_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_HuoJinRen_JiuHuanDao_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_HuoJinRen_JiuHuanDao_ForBiHai_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_HuoJinRen_JiuHuanDao_Summon_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_HuoJinRen_TongGun_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_HuoJinRen_TongGun_ForBiHai_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_HuoJinRen_TongGun_Summon_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_HuoTieRen_Fist_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_HuoTieRen_Fist_ForBiHai_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_HuoTieRen_JiuHuanDao_ForBiHai_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_HuoTieRen_TongGun_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_HuoTieRen_jiuHuanDao_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_HuoTongRen_Fist_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_HuoTongRen_Fist_ForBiHai_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_HuoTongRen_Fist_NPCHelper_LuJiaCun_001_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_HuoTongRen_Fist_Summon_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_HuoTongRen_TongGun_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_HuoTongRen_jiuHuanDao_C"] = {ice=-0.16, duration=-0.16},
    },
    poisonResistances = {
      ["BP_Monster_HuoJinRen_Fist_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_HuoJinRen_Fist_ForBiHai_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_HuoJinRen_Fist_Summon_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_HuoJinRen_JiuHuanDao_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_HuoJinRen_JiuHuanDao_ForBiHai_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_HuoJinRen_JiuHuanDao_Summon_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_HuoJinRen_TongGun_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_HuoJinRen_TongGun_ForBiHai_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_HuoJinRen_TongGun_Summon_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_HuoTieRen_Fist_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_HuoTieRen_Fist_ForBiHai_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_HuoTieRen_JiuHuanDao_ForBiHai_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_HuoTieRen_TongGun_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_HuoTieRen_jiuHuanDao_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_HuoTongRen_Fist_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_HuoTongRen_Fist_ForBiHai_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_HuoTongRen_Fist_NPCHelper_LuJiaCun_001_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_HuoTongRen_Fist_Summon_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_HuoTongRen_TongGun_C"] = {damage=-0.16, buildup=-0.16},
      ["BP_Monster_HuoTongRen_jiuHuanDao_C"] = {damage=-0.16, buildup=-0.16},
    },
    codexNames = {
      ["BP_Monster_HuoJinRen_Fist_C"] = "活金人.拳",
      ["BP_Monster_HuoJinRen_JiuHuanDao_C"] = "活金人.刀",
      ["BP_Monster_HuoJinRen_TongGun_C"] = "活金人.棍",
      ["BP_Monster_HuoTieRen_Fist_C"] = "活铁人.拳",
      ["BP_Monster_HuoTieRen_TongGun_C"] = "活铁人.棍",
      ["BP_Monster_HuoTieRen_jiuHuanDao_C"] = "活铁人.刀",
      ["BP_Monster_HuoTongRen_Fist_C"] = "活铜人.拳",
    },
    codexIcons = {
      ["BP_Monster_HuoJinRen_Fist_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_HuoJinRen_Fist_w.T_BP_Monster_HuoJinRen_Fist_w",
      ["BP_Monster_HuoJinRen_JiuHuanDao_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_HuoJinRen_JiuHuanDao_w.T_BP_Monster_HuoJinRen_JiuHuanDao_w",
      ["BP_Monster_HuoJinRen_TongGun_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_HuoJinRen_TongGun_w.T_BP_Monster_HuoJinRen_TongGun_w",
      ["BP_Monster_HuoTieRen_Fist_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_HuoTongRen_Iron_Fist_w.T_BP_Monster_HuoTongRen_Iron_Fist_w",
      ["BP_Monster_HuoTieRen_TongGun_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_HuoTongRen_iron_TongGun_w.T_BP_Monster_HuoTongRen_iron_TongGun_w",
      ["BP_Monster_HuoTieRen_jiuHuanDao_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_HuoTongRen_Iron_jiuHuanDao_w.T_BP_Monster_HuoTongRen_Iron_jiuHuanDao_w",
      ["BP_Monster_HuoTongRen_Fist_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_HuoTongRen_Fist_w.T_BP_Monster_HuoTongRen_Fist_w",
    },
    remnantClasses = {
      ["/PBZCombatAsset/ActorData/Mobs/HuoTongRen/HuoJinRen_BP/BP_Monster_HuoJinRen_Fist.BP_Monster_HuoJinRen_Fist_C"] = "活金人.拳",
      ["/PBZCombatAsset/ActorData/Mobs/HuoTongRen/HuoJinRen_BP/BP_Monster_HuoJinRen_JiuHuanDao.BP_Monster_HuoJinRen_JiuHuanDao_C"] = "活金人.刀",
      ["/PBZCombatAsset/ActorData/Mobs/HuoTongRen/HuoJinRen_BP/BP_Monster_HuoJinRen_TongGun.BP_Monster_HuoJinRen_TongGun_C"] = "活金人.棍",
      ["/PBZCombatAsset/ActorData/Mobs/HuoTongRen/HuoTieRen_BP/BP_Monster_HuoTieRen_Fist.BP_Monster_HuoTieRen_Fist_C"] = "活铁人.拳",
      ["/PBZCombatAsset/ActorData/Mobs/HuoTongRen/HuoTieRen_BP/BP_Monster_HuoTieRen_TongGun.BP_Monster_HuoTieRen_TongGun_C"] = "活铁人.棍",
      ["/PBZCombatAsset/ActorData/Mobs/HuoTongRen/HuoTieRen_BP/BP_Monster_HuoTieRen_jiuHuanDao.BP_Monster_HuoTieRen_jiuHuanDao_C"] = "活铁人.刀",
      ["/PBZCombatAsset/ActorData/Mobs/HuoTongRen/HuoTongRen_BP/BP_Monster_HuoTongRen_Fist.BP_Monster_HuoTongRen_Fist_C"] = "活铜人.拳",
    },
    trainerRegions = {
      ["BP_Monster_HuoJinRen_Fist_C"] = "FuJiZhiLin",
      ["BP_Monster_HuoJinRen_JiuHuanDao_C"] = "FuJiZhiLin",
      ["BP_Monster_HuoJinRen_TongGun_C"] = "FuJiZhiLin",
      ["BP_Monster_HuoTieRen_Fist_C"] = "MeiGuHu",
      ["BP_Monster_HuoTieRen_TongGun_C"] = "MeiGuHu",
      ["BP_Monster_HuoTieRen_jiuHuanDao_C"] = "MeiGuHu",
      ["BP_Monster_HuoTongRen_Fist_C"] = "XiGu",
    },
    hpBase = 1300,
    variantHp = {
      ["BP_Monster_HuoJinRen_Fist_ForBiHai_C"] = 1100.0,
      ["BP_Monster_HuoJinRen_JiuHuanDao_ForBiHai_C"] = 1100.0,
      ["BP_Monster_HuoJinRen_TongGun_ForBiHai_C"] = 1100.0,
      ["BP_Monster_HuoTieRen_Fist_C"] = 1200.0,
      ["BP_Monster_HuoTieRen_Fist_ForBiHai_C"] = 1100.0,
      ["BP_Monster_HuoTieRen_JiuHuanDao_ForBiHai_C"] = 1100.0,
      ["BP_Monster_HuoTieRen_TongGun_C"] = 1200.0,
      ["BP_Monster_HuoTieRen_jiuHuanDao_C"] = 1200.0,
      ["BP_Monster_HuoTongRen_Fist_C"] = 1100.0,
      ["BP_Monster_HuoTongRen_Fist_ForBiHai_C"] = 1100.0,
      ["BP_Monster_HuoTongRen_Fist_NPCHelper_LuJiaCun_001_C"] = 1100.0,
      ["BP_Monster_HuoTongRen_Fist_Summon_C"] = 1100.0,
      ["BP_Monster_HuoTongRen_TongGun_C"] = 1100.0,
      ["BP_Monster_HuoTongRen_jiuHuanDao_C"] = 1100.0,
    },
    qiBase = 800.0,
    variantQi = {
      ["BP_Monster_HuoTongRen_Base_C"] = 0,
      ["BP_Monster_HuoTongRen_C"] = 0,
    },
    pressureBase = 100.0,
    variantPressure = {
      ["BP_Monster_HuoJinRen_Fist_ForBiHai_C"] = 60.0,
      ["BP_Monster_HuoJinRen_Fist_Summon_C"] = 20.0,
      ["BP_Monster_HuoJinRen_JiuHuanDao_ForBiHai_C"] = 60.0,
      ["BP_Monster_HuoJinRen_JiuHuanDao_Summon_C"] = 20.0,
      ["BP_Monster_HuoJinRen_TongGun_ForBiHai_C"] = 60.0,
      ["BP_Monster_HuoJinRen_TongGun_Summon_C"] = 20.0,
      ["BP_Monster_HuoTieRen_Fist_ForBiHai_C"] = 60.0,
      ["BP_Monster_HuoTieRen_JiuHuanDao_ForBiHai_C"] = 60.0,
      ["BP_Monster_HuoTongRen_Base_C"] = 0,
      ["BP_Monster_HuoTongRen_C"] = 0,
      ["BP_Monster_HuoTongRen_Fist_ForBiHai_C"] = 60.0,
      ["BP_Monster_HuoTongRen_Fist_Summon_C"] = 20.0,
    },
    attackBase = 100.0,
    variantAttack = {
      ["BP_Monster_HuoJinRen_Fist_ForBiHai_C"] = 60.0,
      ["BP_Monster_HuoJinRen_Fist_Summon_C"] = 20.0,
      ["BP_Monster_HuoJinRen_JiuHuanDao_ForBiHai_C"] = 60.0,
      ["BP_Monster_HuoJinRen_JiuHuanDao_Summon_C"] = 20.0,
      ["BP_Monster_HuoJinRen_TongGun_ForBiHai_C"] = 60.0,
      ["BP_Monster_HuoJinRen_TongGun_Summon_C"] = 20.0,
      ["BP_Monster_HuoTieRen_Fist_ForBiHai_C"] = 60.0,
      ["BP_Monster_HuoTieRen_JiuHuanDao_ForBiHai_C"] = 60.0,
      ["BP_Monster_HuoTongRen_Base_C"] = 0,
      ["BP_Monster_HuoTongRen_C"] = 0,
      ["BP_Monster_HuoTongRen_Fist_ForBiHai_C"] = 60.0,
      ["BP_Monster_HuoTongRen_Fist_Summon_C"] = 20.0,
    },
    inflictionBase = 1000.0,
    variantInfliction = {
      ["BP_Monster_HuoTongRen_Base_C"] = 0,
      ["BP_Monster_HuoTongRen_C"] = 0,
    },
    displayAsset = "/HuaShira/Characters/Monster/HuoTongRen/HuoTongRen.HuoTongRen",
    idlePose = "/HuaShira/Characters/Monster/HuoTongRen/Anim/Fist/HuoTongRen_Fist_Battle_Idle.HuoTongRen_Fist_Battle_Idle",
    weaponSets = {
      {
      },
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/Monster/HuoTongRen/Weapon/HuoTongRen_Weapon_JiuHuanDao.HuoTongRen_Weapon_JiuHuanDao", parent="body", socket="weapon_r_Socket" },
      },
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/Monster/HuoTongRen/Weapon/HuoTongRen_Weapon_TongGun.HuoTongRen_Weapon_TongGun", parent="body", socket="weapon_r_Socket" },
      },
    },
    weaponSet = 1,
    variantWeaponSet = {
      ["BP_Monster_HuoJinRen_JiuHuanDao_C"] = 2,
      ["BP_Monster_HuoJinRen_JiuHuanDao_ForBiHai_C"] = 2,
      ["BP_Monster_HuoJinRen_JiuHuanDao_Summon_C"] = 2,
      ["BP_Monster_HuoJinRen_TongGun_C"] = 3,
      ["BP_Monster_HuoJinRen_TongGun_ForBiHai_C"] = 3,
      ["BP_Monster_HuoJinRen_TongGun_Summon_C"] = 3,
      ["BP_Monster_HuoTieRen_JiuHuanDao_ForBiHai_C"] = 2,
      ["BP_Monster_HuoTieRen_TongGun_C"] = 3,
      ["BP_Monster_HuoTieRen_jiuHuanDao_C"] = 2,
      ["BP_Monster_HuoTongRen_TongGun_C"] = 3,
      ["BP_Monster_HuoTongRen_jiuHuanDao_C"] = 2,
    },
    variants = {
      ["BP_Monster_HuoJinRen_Fist_C"] = {
        moves = {
          { name = "背身打+踢", kind = "normal", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0, duration = 3.16, impactSeconds = 0.791, pose = {asset="/HuaShira/Characters/Monster/HuoTongRen/Anim/Fist/HuoTongRen_Fist_Skill_01.HuoTongRen_Fist_Skill_01", start=0.511, impact=0.791, finish=1.051}, shieldImpact = "contact", travelCm = 52.93 },
          { name = "飞天拳-蓝眼", kind = "special", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0.3, duration = 3.03, impactSeconds = 1.701, pose = {asset="/HuaShira/Characters/Monster/HuoTongRen/Anim/Fist/HuoTongRen_Fist_Skill_02.HuoTongRen_Fist_Skill_02", start=1.421, impact=1.701, finish=1.961}, shieldImpact = "contact", travelCm = 95.1 },
          { name = "右跑直拳", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.3, duration = 3.41, impactSeconds = 2.07, pose = {asset="/HuaShira/Characters/Monster/HuoTongRen/Anim/Fist/HuoTongRen_Fist_Skill_03.HuoTongRen_Fist_Skill_03", start=1.790, impact=2.070, finish=2.330}, shieldImpact = "contact", travelCm = 281.53 },
          { name = "左跑旋转踢", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.5, duration = 3.46, impactSeconds = 2.192, pose = {asset="/HuaShira/Characters/Monster/HuoTongRen/Anim/Fist/HuoTongRen_Fist_Skill_04.HuoTongRen_Fist_Skill_04", start=1.912, impact=2.192, finish=2.452}, shieldImpact = "contact", travelCm = 895.22 },
        },
      },
      ["BP_Monster_HuoJinRen_JiuHuanDao_C"] = {
        moves = {
          { name = "横砍+后跳-蓝眼", kind = "normal", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0, duration = 3.6, impactSeconds = 0.746, pose = {asset="/HuaShira/Characters/Monster/HuoTongRen/Anim/Knife/HuoTongRen_Knife_SpecialAttack_03.HuoTongRen_Knife_SpecialAttack_03", start=0.666, impact=0.946, finish=1.206}, shieldImpact = "contact", travelCm = 24.54 },
          { name = "前跳刺", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.4, duration = 2.93, impactSeconds = 1.267, pose = {asset="/HuaShira/Characters/Monster/HuoTongRen/Anim/Knife/HuoTongRen_Knife_SpecialAttack_05.HuoTongRen_Knife_SpecialAttack_05", start=0.987, impact=1.267, finish=1.527}, shieldImpact = "contact", travelCm = 26.29 },
          { name = "前跳劈", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.3, duration = 3.15, impactSeconds = 1.184, pose = {asset="/HuaShira/Characters/Monster/HuoTongRen/Anim/Knife/HuoTongRen_Knife_SpecialAttack_06.HuoTongRen_Knife_SpecialAttack_06", start=0.904, impact=1.184, finish=1.444}, shieldImpact = "contact", travelCm = 82.15 },
          { name = "左跑挥刀", kind = "normal", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0, duration = 2.08, impactSeconds = 1.002, pose = {asset="/HuaShira/Characters/Monster/HuoTongRen/Anim/Knife/HuoTongRen_Knife_SpecialAttack_04_L.HuoTongRen_Knife_SpecialAttack_04_L", start=0.722, impact=1.002, finish=1.262}, shieldImpact = "contact", travelCm = 338.67 },
        },
      },
      ["BP_Monster_HuoJinRen_TongGun_C"] = {
        moves = {
          { name = "旋转打", kind = "normal", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0, duration = 3.36, impactSeconds = 1.391, pose = {asset="/HuaShira/Characters/Monster/HuoTongRen/Anim/Stick/HuoTongRen_Stick_Attack_01_B.HuoTongRen_Stick_Attack_01_B", start=1.111, impact=1.391, finish=1.651}, shieldImpact = "contact", travelCm = 26.01 },
          { name = "连打", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.2, duration = 2.06, impactSeconds = 0.291, pose = {asset="/HuaShira/Characters/Monster/HuoTongRen/Anim/Stick/HuoTongRen_Stick_Skill_06.HuoTongRen_Stick_Skill_06", start=2.311, impact=2.591, finish=2.851}, shieldImpact = "contact", travelCm = 12.11 },
          { name = "扫地飞踢", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.2, duration = 3.86, impactSeconds = 0.47, pose = {asset="/HuaShira/Characters/Monster/HuoTongRen/Anim/Stick/HuoTongRen_Stick_Skill_02.HuoTongRen_Stick_Skill_02", start=0.190, impact=0.470, finish=0.730}, shieldImpact = "contact", travelCm = 23.54 },
          { name = "左挥+前顶", kind = "normal", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0, duration = 2.93, impactSeconds = 0.809, pose = {asset="/HuaShira/Characters/Monster/HuoTongRen/Anim/Stick/HuoTongRen_Stick_Attack_01_A.HuoTongRen_Stick_Attack_01_A", start=0.529, impact=0.809, finish=1.069}, shieldImpact = "contact", travelCm = 24.27 },
        },
      },
      ["BP_Monster_HuoTongRen_Fist_C"] = {
        moves = {
          { name = "背身打+踢", kind = "normal", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0, duration = 3.16, impactSeconds = 0.791, pose = {asset="/HuaShira/Characters/Monster/HuoTongRen/Anim/Fist/HuoTongRen_Fist_Skill_01.HuoTongRen_Fist_Skill_01", start=0.511, impact=0.791, finish=1.051}, shieldImpact = "contact", travelCm = 52.93 },
          { name = "飞天拳-蓝眼", kind = "special", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0.3, duration = 3.03, impactSeconds = 1.701, pose = {asset="/HuaShira/Characters/Monster/HuoTongRen/Anim/Fist/HuoTongRen_Fist_Skill_02.HuoTongRen_Fist_Skill_02", start=1.421, impact=1.701, finish=1.961}, shieldImpact = "contact", travelCm = 95.1 },
          { name = "右跑直拳", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.3, duration = 3.41, impactSeconds = 2.07, pose = {asset="/HuaShira/Characters/Monster/HuoTongRen/Anim/Fist/HuoTongRen_Fist_Skill_03.HuoTongRen_Fist_Skill_03", start=1.790, impact=2.070, finish=2.330}, shieldImpact = "contact", travelCm = 281.53 },
          { name = "左跑旋转踢", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.5, duration = 3.46, impactSeconds = 2.192, pose = {asset="/HuaShira/Characters/Monster/HuoTongRen/Anim/Fist/HuoTongRen_Fist_Skill_04.HuoTongRen_Fist_Skill_04", start=1.912, impact=2.192, finish=2.452}, shieldImpact = "contact", travelCm = 895.22 },
        },
      },
    },
    moves = {
      { name = "横砍+后跳-蓝眼", kind = "normal", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0, duration = 3.8, impactSeconds = 0.946, pose = {asset="/HuaShira/Characters/Monster/HuoTongRen/Anim/Knife/HuoTongRen_Knife_SpecialAttack_03.HuoTongRen_Knife_SpecialAttack_03", start=0.666, impact=0.946, finish=1.206}, shieldImpact = "contact", travelCm = 24.54, hitWindows = {0.9459,1.0448} },
      { name = "飞天拳-蓝眼", kind = "special", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0.3, duration = 3.03, impactSeconds = 1.701, pose = {asset="/HuaShira/Characters/Monster/HuoTongRen/Anim/Fist/HuoTongRen_Fist_Skill_02.HuoTongRen_Fist_Skill_02", start=1.421, impact=1.701, finish=1.961}, shieldImpact = "contact", travelCm = 95.1, hitWindows = {1.7011,1.8788} },
      { name = "前跳刺", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 2.93, impactSeconds = 1.267, pose = {asset="/HuaShira/Characters/Monster/HuoTongRen/Anim/Knife/HuoTongRen_Knife_SpecialAttack_05.HuoTongRen_Knife_SpecialAttack_05", start=0.987, impact=1.267, finish=1.527}, shieldImpact = "contact", travelCm = 26.29, hitWindows = {1.2668,1.4585} },
      { name = "前跳劈", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 3.15, impactSeconds = 1.184, pose = {asset="/HuaShira/Characters/Monster/HuoTongRen/Anim/Knife/HuoTongRen_Knife_SpecialAttack_06.HuoTongRen_Knife_SpecialAttack_06", start=0.904, impact=1.184, finish=1.444}, shieldImpact = "contact", travelCm = 82.15, hitWindows = {1.1841,1.3230} },
    },
  },
  ["JiangJun"] = {
    name = "堕落将军武轩",
    actors = { "BP_Monster_WuXuan_C" },
    capsules = {
      ["BP_Monster_WuXuan_C"] = {radius=90, height=200},
    },
    armorWear = {
      ["BP_Monster_WuXuan_C"] = {contact=3},
    },
    bloodResistances = {
      ["BP_Monster_WuXuan_C"] = {small=1, burst=1},
    },
    frostResistances = {
      ["BP_Monster_WuXuan_C"] = {duration=-0.5},
    },
    poisonResistances = {
      ["BP_Monster_WuXuan_C"] = {buildup=-0.5},
    },
    codexIcons = {
      ["BP_Monster_WuXuan_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_WuXuan_w.T_BP_Monster_WuXuan_w",
    },
    hpBase = 10000,
    qiBase = 4000.0,
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/EliteMonster/JiangJun/WuXuan.WuXuan",
    idlePose = "/HuaShira/Characters/EliteMonster/JiangJun/WuXuan_Anim/WuXuan_Battle_Idle.WuXuan_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/EliteMonster/JiangJun/Weapon/WuXuan_Weapon.WuXuan_Weapon", parent="body", socket="weapon_r_Socket" },
      },
    },
    moves = {
      { name = "技能 回马枪旋转", kind = "normal", mult = 0.2, pressure = 0.2, weight = 200, costShare = 0, duration = 4.83, impactSeconds = 1.573, pose = {asset="/HuaShira/Characters/EliteMonster/JiangJun/WuXuan_Anim/WuXuan_Attack_02_C.WuXuan_Attack_02_C", start=1.293, impact=1.573, finish=1.833}, shieldImpact = "contact", hitWindows = {1.5731,2.0512,2.0652,2.4335} },
      { name = "二连下砸", kind = "special", mult = 1.0, pressure = 1, weight = 150, costShare = 0.4, duration = 5.83, impactSeconds = 1.772, pose = {asset="/HuaShira/Characters/EliteMonster/JiangJun/WuXuan_Anim/WuXuan_Attack_01_A.WuXuan_Attack_01_A", start=1.492, impact=1.772, finish=2.032}, shieldImpact = "contact", hitWindows = {1.7716,1.8945,3.4815,3.5506} },
      { name = "飞天下砸", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 3.83, impactSeconds = 1.348, pose = {asset="/HuaShira/Characters/EliteMonster/JiangJun/WuXuan_Anim/WuXuan_Skill_07.WuXuan_Skill_07", start=1.068, impact=1.348, finish=1.608}, shieldImpact = "contact", hitWindows = {1.3483,1.4940} },
      { name = "特殊攻击 右大回旋", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.5, duration = 4.65, impactSeconds = 1.728, pose = {asset="/HuaShira/Characters/EliteMonster/JiangJun/WuXuan_Anim/WuXuan_Attack_02_A.WuXuan_Attack_02_A", start=1.448, impact=1.728, finish=1.988}, shieldImpact = "contact", hitWindows = {1.7285,2.2062} },
    },
  },
  ["LionDancer"] = {
    name = "舞狮尊主",
    actors = { "BP_Monster_LionDancer_C" },
    capsules = {
      ["BP_Monster_LionDancer_C"] = {radius=88.9315, height=220},
    },
    armorWear = {
      ["BP_Monster_LionDancer_C"] = {contact=0.3},
    },
    bloodResistances = {
      ["BP_Monster_LionDancer_C"] = {small=0.6, burst=0.6},
    },
    frostResistances = {
      ["BP_Monster_LionDancer_C"] = {ice=0.3, duration=0.3},
    },
    lightningResistances = {
      ["BP_Monster_LionDancer_C"] = {damage=-0.3},
    },
    poisonResistances = {
      ["BP_Monster_LionDancer_C"] = {damage=0.6, buildup=0.6},
    },
    codexIcons = {
      ["BP_Monster_LionDancer_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_LionDancer_w.T_BP_Monster_LionDancer_w",
    },
    hpBase = 9000,
    qiBase = 3000.0,
    pressureBase = 130.0,
    attackBase = 130.0,
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/EliteBoss/LionDancer/SkinParts/LionDancer_Hero_Body_Battle.LionDancer_Hero_Body_Battle",
    displayFitFraction = 0.55,
    idlePose = "/HuaShira/Characters/EliteBoss/LionDancer/Anim/LionDancer_Battle_Idle.LionDancer_Battle_Idle",
    displayParts = {
      { name="Head", asset="/HuaShira/Characters/EliteBoss/LionDancer/SkinParts/LionDancer_Weapon_Head_Battle.LionDancer_Weapon_Head_Battle", parent="body" },
      { name="SkeletalMesh", asset="/HuaShira/Characters/EliteBoss/LionDancer/SkinParts/LionDancer_Hero_Back_Body_Battle.LionDancer_Hero_Back_Body_Battle", parent="body" },
      { name="SkeletalMesh1", asset="/HuaShira/Characters/EliteBoss/LionDancer/SkinParts/LionDancer_Hero_Back_Cloth_Battle.LionDancer_Hero_Back_Cloth_Battle", parent="body" },
      { name="SkeletalMesh2", asset="/HuaShira/Characters/EliteBoss/LionDancer/SkinParts/LionDancer_Hero_Cloth_Battle.LionDancer_Hero_Cloth_Battle", parent="body" },
      { name="SkeletalMesh3", asset="/HuaShira/Characters/EliteBoss/LionDancer/SkinParts/LionDancer_PI_Cloth_Battle.LionDancer_PI_Cloth_Battle", parent="body" },
    },
    moves = {
      { name = "黑光三连击蓝眼（红温爆炸", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 5.9, impactSeconds = 0.762, pose = {asset="/HuaShira/Characters/EliteBoss/LionDancer/Anim/LionDancer_Skill_13.LionDancer_Skill_13", start=0.482, impact=0.762, finish=1.022}, shieldImpact = "contact", hitWindows = {0.7617,1.0942,1.7219,2.0844,3.1493,3.5132} },
      { name = "特殊攻击-非过热-二连上挑", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 3.57, impactSeconds = 1.061, pose = {asset="/HuaShira/Characters/EliteBoss/LionDancer/Anim/LionDancer_SpecialAttack_03.LionDancer_SpecialAttack_03", start=0.781, impact=1.061, finish=1.321}, shieldImpact = "contact", hitWindows = {1.0612,1.2352,1.7471,1.9211} },
      { name = "二连甩尾", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 3.63, impactSeconds = 0.647, pose = {asset="/HuaShira/Characters/EliteBoss/LionDancer/Anim/LionDancer_Skill_08.LionDancer_Skill_08", start=0.367, impact=0.647, finish=0.907}, shieldImpact = "contact", hitWindows = {0.6470,0.9216,1.2337,1.3537} },
      { name = "特殊攻击-非过热-二连顶", kind = "special", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0.3, duration = 3.3, impactSeconds = 0.873, pose = {asset="/HuaShira/Characters/EliteBoss/LionDancer/Anim/LionDancer_Skill_12.LionDancer_Skill_12", start=0.593, impact=0.873, finish=1.133}, shieldImpact = "contact", hitWindows = {0.8731,1.0078,1.5417,1.6923} },
    },
  },
  ["LionDancer_P2"] = {
    name = "舞狮尊主：烈焰",
    actors = { "BP_Monster_LionDancer_P2_C" },
    capsules = {
      ["BP_Monster_LionDancer_P2_C"] = {radius=90, height=220},
    },
    armorWear = {
      ["BP_Monster_LionDancer_P2_C"] = {contact=0.3},
    },
    bloodResistances = {
      ["BP_Monster_LionDancer_P2_C"] = {small=0.6, burst=0.6},
    },
    frostResistances = {
      ["BP_Monster_LionDancer_P2_C"] = {ice=0.3, duration=0.3},
    },
    lightningResistances = {
      ["BP_Monster_LionDancer_P2_C"] = {damage=-0.3},
    },
    poisonResistances = {
      ["BP_Monster_LionDancer_P2_C"] = {damage=0.6, buildup=0.6},
    },
    codexIcons = {
      ["BP_Monster_LionDancer_P2_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_LionDancer_P2_w.T_BP_Monster_LionDancer_P2_w",
    },
    hpBase = 10000,
    qiBase = 4000.0,
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/EliteBoss/LionDancer_P2/LionDancer_P2.LionDancer_P2",
    idlePose = "/HuaShira/Characters/EliteBoss/LionDancer_P2/Anim/LionDancer_P2_Battle_Idle.LionDancer_P2_Battle_Idle",
    moves = {
      { name = "布兰卡跳劈（蓝眼", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 5.6, impactSeconds = 1.214, pose = {asset="/HuaShira/Characters/EliteBoss/LionDancer_P2/Anim/LionDancer_P2_SpecialAttack_02_A.LionDancer_P2_SpecialAttack_02_A", start=0.934, impact=1.214, finish=1.474}, shieldImpact = "contact", hitWindows = {1.2145,1.3885,3.1269,3.3009} },
      { name = "技能-过热-快炸", kind = "special", mult = 1.0, pressure = 1, weight = 300, costShare = 0.3, duration = 1.97, impactSeconds = 0.925, pose = {asset="/HuaShira/Characters/EliteBoss/LionDancer_P2/Anim/LionDancer_P2_Skill_08.LionDancer_P2_Skill_08", start=0.645, impact=0.925, finish=1.185}, hitWindows = {0.9245,1.0150} },
      { name = "技能-过热-蓄力炸", kind = "special", mult = 1.0, pressure = 1, weight = 300, costShare = 0.3, duration = 3.3, impactSeconds = 1.264, pose = {asset="/HuaShira/Characters/EliteBoss/LionDancer_P2/Anim/LionDancer_P2_Skill_09.LionDancer_P2_Skill_09", start=0.984, impact=1.264, finish=1.524}, hitWindows = {1.2643,1.3548} },
      { name = "==上柱==攻击·特殊攻击-右跑突刺", kind = "special", mult = 1.0, pressure = 1, weight = 200, costShare = 0.3, duration = 3.17, impactSeconds = 1.645, pose = {asset="/HuaShira/Characters/EliteBoss/LionDancer_P2/Anim/LionDancer_P2_Skill_12.LionDancer_P2_Skill_12", start=1.365, impact=1.645, finish=1.905}, shieldImpact = "contact", hitWindows = {1.6450,2.1456} },
    },
  },
  ["LuanShi"] = {
    name = "拳痴：铁狂 / 少主护卫：铁鬼",
    actors = { "BP_Monster_LuanShi_C", "BP_Monster_Quan_Base_C", "BP_Monster_TieGui_C", "BP_Monster_TieGui_Solo_C", "BP_Monster_TieGui_Stand_C" },
    capsules = {
      ["BP_Monster_LuanShi_C"] = {radius=60, height=120},
      ["BP_Monster_Quan_Base_C"] = {radius=60, height=120},
      ["BP_Monster_TieGui_C"] = {radius=60, height=120},
      ["BP_Monster_TieGui_Solo_C"] = {radius=60, height=120},
      ["BP_Monster_TieGui_Stand_C"] = {radius=60, height=120},
    },
    armorWear = {
      ["BP_Monster_LuanShi_C"] = {contact=3},
      ["BP_Monster_Quan_Base_C"] = {contact=3},
      ["BP_Monster_TieGui_C"] = {contact=3},
      ["BP_Monster_TieGui_Solo_C"] = {contact=3},
      ["BP_Monster_TieGui_Stand_C"] = {contact=3},
    },
    frostResistances = {
      ["BP_Monster_LuanShi_C"] = {ice=-0.16, duration=-0.16},
      ["BP_Monster_Quan_Base_C"] = {ice=-0.16, duration=-0.16},
    },
    lightningResistances = {
      ["BP_Monster_LuanShi_C"] = {damage=0.3},
      ["BP_Monster_Quan_Base_C"] = {damage=0.3},
    },
    codexNames = {
      ["BP_Monster_LuanShi_C"] = "拳痴：铁狂",
      ["BP_Monster_TieGui_C"] = "少主护卫：铁鬼",
    },
    codexIcons = {
      ["BP_Monster_LuanShi_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_LuanShi_w.T_BP_Monster_LuanShi_w",
      ["BP_Monster_TieGui_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_TieGui_w.T_BP_Monster_TieGui_w",
    },
    hpBase = 9000,
    variantHp = {
      ["BP_Monster_TieGui_C"] = 8000.0,
      ["BP_Monster_TieGui_Solo_C"] = 8000.0,
      ["BP_Monster_TieGui_Stand_C"] = 8000.0,
    },
    qiBase = 2400.0,
    variantQi = {
      ["BP_Monster_TieGui_C"] = 1200.0,
      ["BP_Monster_TieGui_Solo_C"] = 2000.0,
      ["BP_Monster_TieGui_Stand_C"] = 1200.0,
    },
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/EliteMonster/LuanShi/LuanShi.LuanShi",
    idlePose = "/HuaShira/Characters/EliteMonster/LuanShi/Anim/LuanShi_Battle_Idle.LuanShi_Battle_Idle",
    displayParts = {
      { name="CA_LuanShi_Hair01", asset="/HuaShira/Characters/EliteMonster/LuanShi/SkinParts/CA_LuanShi_Hair01.CA_LuanShi_Hair01", parent="body", cloth=true },
      { name="meshhead", asset="/HuaShira/Characters/EliteMonster/LuanShi/SkinParts/LuanShi_Head.LuanShi_Head", parent="body" },
      { name="CA_LuanShi_Cloth01", asset="/HuaShira/Characters/EliteMonster/LuanShi/SkinParts/CA_LuanShi_Cloth01.CA_LuanShi_Cloth01", parent="body", cloth=true },
    },
    moves = {
      { name = "转身手刀", kind = "normal", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0, duration = 2.5, impactSeconds = 0.602, pose = {asset="/HuaShira/Characters/EliteMonster/TieGui/Anim/TieGui_Attack_02_A.TieGui_Attack_02_A", start=0.322, impact=0.602, finish=0.862}, shieldImpact = "contact", hitWindows = {0.6019,0.7019} },
      { name = "原地蓄力踢腿+爪击反击击退", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 2.53, impactSeconds = 1.086, pose = {asset="/HuaShira/Characters/EliteMonster/LuanShi/Anim/LuanShi_SpecialAttack_02_TangLang_B.LuanShi_SpecialAttack_02_TangLang_B", start=0.500, impact=0.780, finish=1.532}, shieldImpact = "contact", hitWindows = {1.0860,1.3757,1.9790,2.1027}, contacts = {{impactSeconds=1.979, poseTime=1.272, mult=1.2, pressure=1.2}} },
      { name = "左闪发波", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.5, duration = 3.23, impactSeconds = 1.204, pose = {asset="/HuaShira/Characters/EliteMonster/TieGui/Anim/TieGui_SpecialAttack_10.TieGui_SpecialAttack_10", start=0.924, impact=1.204, finish=1.464}, hitWindows = {1.2037,1.2371} },
      { name = "转身蹬腿", kind = "special", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0.3, duration = 3.22, impactSeconds = 0.643, pose = {asset="/HuaShira/Characters/EliteMonster/LuanShi/Anim/LuanShi_SpecialAttack_03_She_B.LuanShi_SpecialAttack_03_She_B", start=0.363, impact=0.643, finish=0.903}, shieldImpact = "contact", hitWindows = {0.6431,0.8045,1.2279,1.4842} },
    },
  },
  ["MaleDoll"] = {
    name = "合金炮偶 / 鬼枪盾偶 / 阳体人偶：下半身 / 阳体人偶：上半身 / 画戟战偶 / 枪盾人偶 / 阳体人偶 / 寒冰乐师偶",
    actors = { "BP_Monster_MaleDoll_Cannon_C", "BP_Monster_MaleDoll_GuiQiangDun_C", "BP_Monster_MaleDoll_Half_Down_C", "BP_Monster_MaleDoll_Half_Up_C", "BP_Monster_MaleDoll_Ice_C", "BP_Monster_MaleDoll_QiangDun_C", "BP_Monster_MaleDoll_Weaponless_C", "BP_Monster_MaleDoll_YuGu_C" },
    shields = {
      ["BP_Monster_MaleDoll_GuiQiangDun_C"] = {asset="/HuaShira/Characters/Monster/MaleDoll/Anim/MaleDoll_Spear_Shield/DefenceNormal/MaleDoll_Spear_Shield_Deflect_A.MaleDoll_Spear_Shield_Deflect_A", start=0, counter=0, durability=0.5, passiveClass="GA_MaleDoll_QiangDun_MonsterShield_Passive_C", shieldAsset="/HuaShira/Characters/Monster/MaleDoll/Weapon/MaleDoll_Weapon_Shield_02.MaleDoll_Weapon_Shield_02"},
      ["BP_Monster_MaleDoll_QiangDun_C"] = {asset="/HuaShira/Characters/Monster/MaleDoll/Anim/MaleDoll_Spear_Shield/DefenceNormal/MaleDoll_Spear_Shield_Deflect_A.MaleDoll_Spear_Shield_Deflect_A", start=0, counter=0, durability=0.5, passiveClass="GA_MaleDoll_QiangDun_MonsterShield_Passive_C", shieldAsset="/HuaShira/Characters/Monster/MaleDoll/Weapon/MaleDoll_Weapon_Shield.MaleDoll_Weapon_Shield"},
    },
    capsules = {
      ["BP_Monster_MaleDoll_Cannon_C"] = {radius=54.6, height=124.8},
      ["BP_Monster_MaleDoll_GuiQiangDun_C"] = {radius=54.6, height=124.8},
      ["BP_Monster_MaleDoll_Half_Down_C"] = {radius=50.4, height=115.2},
      ["BP_Monster_MaleDoll_Half_Up_C"] = {radius=50.4, height=111.6},
      ["BP_Monster_MaleDoll_Ice_C"] = {radius=42, height=120},
      ["BP_Monster_MaleDoll_QiangDun_C"] = {radius=54.6, height=124.8},
    },
    armorWear = {
      ["BP_Monster_MaleDoll_Cannon_C"] = {contact=0.3},
      ["BP_Monster_MaleDoll_GuiQiangDun_C"] = {contact=0.3},
      ["BP_Monster_MaleDoll_Half_Down_C"] = {contact=0.3},
      ["BP_Monster_MaleDoll_Half_Up_C"] = {contact=0.3},
      ["BP_Monster_MaleDoll_Ice_C"] = {contact=0.3},
      ["BP_Monster_MaleDoll_QiangDun_C"] = {contact=0.3},
      ["BP_Monster_MaleDoll_Weaponless_C"] = {contact=0.3},
      ["BP_Monster_MaleDoll_YuGu_C"] = {contact=0.3},
    },
    bloodResistances = {
      ["BP_Monster_MaleDoll_Cannon_C"] = {small=1, burst=1, nonMeat=true},
      ["BP_Monster_MaleDoll_GuiQiangDun_C"] = {small=1, burst=1, nonMeat=true},
      ["BP_Monster_MaleDoll_Half_Down_C"] = {small=1, burst=1, nonMeat=true},
      ["BP_Monster_MaleDoll_Half_Up_C"] = {small=1, burst=1, nonMeat=true},
      ["BP_Monster_MaleDoll_Ice_C"] = {small=1, burst=1, nonMeat=true},
      ["BP_Monster_MaleDoll_QiangDun_C"] = {small=1, burst=1, nonMeat=true},
      ["BP_Monster_MaleDoll_Weaponless_C"] = {small=1, burst=1, nonMeat=true},
      ["BP_Monster_MaleDoll_YuGu_C"] = {small=1, burst=1, nonMeat=true},
    },
    frostResistances = {
      ["BP_Monster_MaleDoll_Cannon_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_MaleDoll_GuiQiangDun_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_MaleDoll_Half_Down_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_MaleDoll_Half_Up_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_MaleDoll_Ice_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_MaleDoll_QiangDun_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_MaleDoll_Weaponless_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_MaleDoll_YuGu_C"] = {ice=0.3, duration=0.3},
    },
    lightningResistances = {
      ["BP_Monster_MaleDoll_Cannon_C"] = {damage=-0.16},
      ["BP_Monster_MaleDoll_GuiQiangDun_C"] = {damage=-0.16},
      ["BP_Monster_MaleDoll_Half_Down_C"] = {damage=-0.16},
      ["BP_Monster_MaleDoll_Half_Up_C"] = {damage=-0.16},
      ["BP_Monster_MaleDoll_Ice_C"] = {damage=-0.16},
      ["BP_Monster_MaleDoll_QiangDun_C"] = {damage=-0.16},
      ["BP_Monster_MaleDoll_Weaponless_C"] = {damage=-0.16},
      ["BP_Monster_MaleDoll_YuGu_C"] = {damage=-0.16},
    },
    poisonResistances = {
      ["BP_Monster_MaleDoll_Cannon_C"] = {damage=1, buildup=1},
      ["BP_Monster_MaleDoll_GuiQiangDun_C"] = {damage=1, buildup=1},
      ["BP_Monster_MaleDoll_Half_Down_C"] = {damage=1, buildup=1},
      ["BP_Monster_MaleDoll_Half_Up_C"] = {damage=1, buildup=1},
      ["BP_Monster_MaleDoll_Ice_C"] = {damage=1, buildup=1},
      ["BP_Monster_MaleDoll_QiangDun_C"] = {damage=1, buildup=1},
      ["BP_Monster_MaleDoll_Weaponless_C"] = {damage=1, buildup=1},
      ["BP_Monster_MaleDoll_YuGu_C"] = {damage=1, buildup=1},
    },
    codexNames = {
      ["BP_Monster_MaleDoll_Cannon_C"] = "合金炮偶",
      ["BP_Monster_MaleDoll_GuiQiangDun_C"] = "鬼枪盾偶",
      ["BP_Monster_MaleDoll_Half_Down_C"] = "阳体人偶：下半身",
      ["BP_Monster_MaleDoll_Half_Up_C"] = "阳体人偶：上半身",
      ["BP_Monster_MaleDoll_Ice_C"] = "画戟战偶",
      ["BP_Monster_MaleDoll_QiangDun_C"] = "枪盾人偶",
      ["BP_Monster_MaleDoll_Weaponless_C"] = "阳体人偶",
      ["BP_Monster_MaleDoll_YuGu_C"] = "寒冰乐师偶",
    },
    codexIcons = {
      ["BP_Monster_MaleDoll_Cannon_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_MaleDoll_Cannon_w.T_BP_Monster_MaleDoll_Cannon_w",
      ["BP_Monster_MaleDoll_GuiQiangDun_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_MaleDoll_GuiQiangDun_w.T_BP_Monster_MaleDoll_GuiQiangDun_w",
      ["BP_Monster_MaleDoll_Half_Down_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_MaleDoll_Half_Down_w.T_BP_Monster_MaleDoll_Half_Down_w",
      ["BP_Monster_MaleDoll_Half_Up_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_MaleDoll_Half_Up_w.T_BP_Monster_MaleDoll_Half_Up_w",
      ["BP_Monster_MaleDoll_Ice_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_MaleDoll_Ice_w.T_BP_Monster_MaleDoll_Ice_w",
      ["BP_Monster_MaleDoll_QiangDun_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_MaleDoll_QiangDun_w.T_BP_Monster_MaleDoll_QiangDun_w",
      ["BP_Monster_MaleDoll_Weaponless_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_MaleDoll_Weaponless_w.T_BP_Monster_MaleDoll_Weaponless_w",
      ["BP_Monster_MaleDoll_YuGu_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_MaleDoll_YuGu_w.T_BP_Monster_MaleDoll_YuGu_w",
    },
    remnantClasses = {
      ["/PBZCombatAsset/ActorData/Mobs/MaleDoll/BP_Monster_MaleDoll_Cannon.BP_Monster_MaleDoll_Cannon_C"] = "合金炮偶",
      ["/PBZCombatAsset/ActorData/Mobs/MaleDoll/BP_Monster_MaleDoll_GuiQiangDun.BP_Monster_MaleDoll_GuiQiangDun_C"] = "鬼枪盾偶",
      ["/PBZCombatAsset/ActorData/Mobs/MaleDoll/BP_Monster_MaleDoll_Half_Down.BP_Monster_MaleDoll_Half_Down_C"] = "阳体人偶：下半身",
      ["/PBZCombatAsset/ActorData/Mobs/MaleDoll/BP_Monster_MaleDoll_Half_Up.BP_Monster_MaleDoll_Half_Up_C"] = "阳体人偶：上半身",
      ["/PBZCombatAsset/ActorData/Mobs/MaleDoll/BP_Monster_MaleDoll_Ice.BP_Monster_MaleDoll_Ice_C"] = "画戟战偶",
      ["/PBZCombatAsset/ActorData/Mobs/MaleDoll/BP_Monster_MaleDoll_QiangDun.BP_Monster_MaleDoll_QiangDun_C"] = "枪盾人偶",
      ["/PBZCombatAsset/ActorData/Mobs/MaleDoll/BP_Monster_MaleDoll_Weaponless.BP_Monster_MaleDoll_Weaponless_C"] = "阳体人偶",
      ["/PBZCombatAsset/ActorData/Mobs/MaleDoll/BP_Monster_MaleDoll_YuGu.BP_Monster_MaleDoll_YuGu_C"] = "寒冰乐师偶",
    },
    trainerRegions = {
      ["BP_Monster_MaleDoll_Cannon_C"] = "XiMeng",
      ["BP_Monster_MaleDoll_GuiQiangDun_C"] = "XiMeng",
      ["BP_Monster_MaleDoll_Half_Down_C"] = "LuJiaCun",
      ["BP_Monster_MaleDoll_Half_Up_C"] = "LuJiaCun",
      ["BP_Monster_MaleDoll_Ice_C"] = "XiMeng",
      ["BP_Monster_MaleDoll_QiangDun_C"] = "LuJiaCun",
      ["BP_Monster_MaleDoll_Weaponless_C"] = "LuJiaCun",
      ["BP_Monster_MaleDoll_YuGu_C"] = "MeiGuHu",
    },
    hpBase = 800,
    variantHp = {
      ["BP_Monster_MaleDoll_GuiQiangDun_C"] = 1700.0,
      ["BP_Monster_MaleDoll_Half_Down_C"] = 300.0,
      ["BP_Monster_MaleDoll_Half_Up_C"] = 300.0,
      ["BP_Monster_MaleDoll_Ice_C"] = 2000.0,
      ["BP_Monster_MaleDoll_QiangDun_C"] = 1700.0,
      ["BP_Monster_MaleDoll_Weaponless_C"] = 1100.0,
      ["BP_Monster_MaleDoll_YuGu_C"] = 1700.0,
    },
    qiBase = 500.0,
    variantQi = {
      ["BP_Monster_MaleDoll_GuiQiangDun_C"] = 1100.0,
      ["BP_Monster_MaleDoll_Half_Down_C"] = 400.0,
      ["BP_Monster_MaleDoll_Half_Up_C"] = 400.0,
      ["BP_Monster_MaleDoll_Ice_C"] = 1100.0,
      ["BP_Monster_MaleDoll_QiangDun_C"] = 1100.0,
      ["BP_Monster_MaleDoll_Weaponless_C"] = 800.0,
      ["BP_Monster_MaleDoll_YuGu_C"] = 1100.0,
    },
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 1000.0,
    displayAsset = "/HuaShira/Characters/Monster/MaleDoll/MaleDoll_Normal_HalfDoll.MaleDoll_Normal_HalfDoll",
    appearance = { scale={ X=1.3, Y=1.3, Z=1.3 } },
    idlePose = "/HuaShira/Characters/Monster/MaleDoll/Anim/MaleDoll_Cannon/MaleDoll_Cannon_Battle_Idle.MaleDoll_Cannon_Battle_Idle",
    weaponSets = {
      {
        { name="lowerarm_r", asset="/HuaShira/Characters/Monster/MaleDoll/Weapon/MaleDoll_Weapon_Cannon.MaleDoll_Weapon_Cannon", parent="body", socket="lowerarm_r" },
      },
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/Monster/MaleDoll/Weapon/MaleDoll_Weapon_Spear.MaleDoll_Weapon_Spear", parent="body", socket="weapon_r_Socket", materials={ [0]="/Game/PBZContent/Characters/Monster/Renou_Monster/RenOu_Weapon/Materals/MI_Monster_MaleDoll_Weapon_Stand.MI_Monster_MaleDoll_Weapon_Stand" } },
        { name="weapon_l_Socket", asset="/HuaShira/Characters/Monster/MaleDoll/Weapon/MaleDoll_Weapon_Shield_02.MaleDoll_Weapon_Shield_02", parent="body", socket="weapon_l_Socket" },
      },
      {
      },
      {
        { name="weapon_r", asset="/HuaShira/Characters/Monster/MaleDoll/Weapon/MaleDoll_Metal_Weapon.MaleDoll_Metal_Weapon", parent="body", socket="weapon_r", scale3D={ X=1, Y=1, Z=1.1 } },
      },
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/Monster/MaleDoll/Weapon/MaleDoll_Weapon_Spear.MaleDoll_Weapon_Spear", parent="body", socket="weapon_r_Socket", materials={ [0]="/Game/PBZContent/Characters/Monster/Renou_Monster/RenOu_Weapon/Materals/MI_Monster_MaleDoll_Weapon_Stand.MI_Monster_MaleDoll_Weapon_Stand" } },
        { name="weapon_l_Socket", asset="/HuaShira/Characters/Monster/MaleDoll/Weapon/MaleDoll_Weapon_Shield.MaleDoll_Weapon_Shield", parent="body", socket="weapon_l_Socket", materials={ [0]="/Game/PBZContent/Characters/Monster/Renou_Monster/RenOu_Weapon/Materals/MI_Monster_MaleDoll_Weapon_Stand.MI_Monster_MaleDoll_Weapon_Stand" } },
      },
      {
        { name="weapon_l", asset="/HuaShira/Characters/Boss/YuGu/Weapon/YuGu_Weapon.YuGu_Weapon", parent="body", socket="weapon_l" },
      },
    },
    weaponSet = 1,
    variantWeaponSet = {
      ["BP_Monster_MaleDoll_GuiQiangDun_C"] = 2,
      ["BP_Monster_MaleDoll_Half_Down_C"] = 3,
      ["BP_Monster_MaleDoll_Half_Up_C"] = 3,
      ["BP_Monster_MaleDoll_Ice_C"] = 4,
      ["BP_Monster_MaleDoll_QiangDun_C"] = 5,
      ["BP_Monster_MaleDoll_Weaponless_C"] = 3,
      ["BP_Monster_MaleDoll_YuGu_C"] = 6,
    },
    variants = {
      ["BP_Monster_MaleDoll_GuiQiangDun_C"] = {
        appearance = { scale={ X=1.3, Y=1.3, Z=1.3 }, materials={ [0]="/Game/PBZContent/Characters/Monster/YTRO/Material/New/MI_Monster_YTRO_C_01.MI_Monster_YTRO_C_01" } },
        idlePose = "/HuaShira/Characters/Monster/MaleDoll/Anim/MaleDoll_Spear_Shield/MaleDoll_Spear_Shield_Battle_Idle.MaleDoll_Spear_Shield_Battle_Idle",
        moves = {
          { name = "原地喷火", kind = "normal", mult = 0.0, pressure = 0.7, weight = 130, costShare = 0, duration = 2.85, impactSeconds = 0.571, pose = {asset="/HuaShira/Characters/Monster/MaleDoll/Anim/MaleDoll_Spear_Shield/DefenceNormal/MaleDoll_Spear_Shield_SpawnFire.MaleDoll_Spear_Shield_SpawnFire", start=0.291, impact=0.571, finish=0.831}, chaos = 0.7, hitWindows = {0.5709,1.4927} },
          { name = "攻击 二连戳", kind = "special", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0.4, duration = 2.35, impactSeconds = 0.704, pose = {asset="/HuaShira/Characters/Monster/MaleDoll/Anim/MaleDoll_Spear_Shield/MaleDoll_Spear_Shield_Skill_07_A.MaleDoll_Spear_Shield_Skill_07_A", start=0.424, impact=0.704, finish=0.964}, shieldImpact = "contact", hitWindows = {0.7043,0.8369,1.2720,1.4046} },
          { name = "特殊攻击- 枪2连击 1", kind = "special", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0.3, duration = 3.8, impactSeconds = 1.005, pose = {asset="/HuaShira/Characters/Monster/MaleDoll/Anim/MaleDoll_Spear_Shield/MaleDoll_Spear_Shield_SpecialAttack_03_A.MaleDoll_Spear_Shield_SpecialAttack_03_A", start=0.725, impact=1.005, finish=1.265}, shieldImpact = "contact", hitWindows = {1.0055,1.0861,1.5788,1.7038} },
          { name = "枪盾连击 3", kind = "special", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0.3, duration = 3.87, impactSeconds = 0.578, pose = {asset="/HuaShira/Characters/Monster/MaleDoll/Anim/MaleDoll_Spear_Shield/MaleDoll_Spear_Shield_SpecialAttack_03_C.MaleDoll_Spear_Shield_SpecialAttack_03_C", start=0.298, impact=0.578, finish=0.838}, shieldImpact = "contact", hitWindows = {0.5784,0.8497,1.1969,1.4098} },
        },
      },
      ["BP_Monster_MaleDoll_Half_Down_C"] = {
        appearance = { scale={ X=1.2, Y=1.2, Z=1.2 } },
        displayAsset = "/HuaShira/Characters/Monster/MaleDoll/MaleDoll_Half_Down.MaleDoll_Half_Down",
        displayParts = {
        },
        idlePose = "/HuaShira/Characters/Monster/MaleDoll/Anim/MaleDoll_Normal/MaleDoll_Normal_Battle_Idle.MaleDoll_Normal_Battle_Idle",
        moves = {
          { name = "腿砸", kind = "normal", mult = 1.0, pressure = 1, weight = 200, costShare = 0, duration = 3.92, impactSeconds = 0.63, pose = {asset="/HuaShira/Characters/Monster/FemaleDoll/Anim/FemaleDoll_Normal/FemaleDoll_Normal_HeavyAttack_01.FemaleDoll_Normal_HeavyAttack_01", start=0.350, impact=0.630, finish=0.890, bodyRig="/HuaShira/Characters/Monster/MaleDoll/MaleDoll_Normal_FullDoll_Skeleton.MaleDoll_Normal_FullDoll_Skeleton", sourceRig="/HuaShira/Characters/Monster/FemaleDoll/FemaleDoll_Normal_FullDoll_Skeleton.FemaleDoll_Normal_FullDoll_Skeleton"}, shieldImpact = "contact", hitWindows = {0.6300,0.8631} },
          { name = "踢人", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 3.77, impactSeconds = 0.748, pose = {asset="/HuaShira/Characters/Monster/MaleDoll/Anim/MaleDoll_Normal_B/MaleDoll_Normal_B_Attack_02.MaleDoll_Normal_B_Attack_02", start=0.468, impact=0.748, finish=1.008, bodyRig="/HuaShira/Characters/Monster/MaleDoll/MaleDoll_Normal_FullDoll_Skeleton.MaleDoll_Normal_FullDoll_Skeleton", sourceRig="/HuaShira/Characters/Monster/MaleDoll/MaleDoll_Normal_HalfDoll_B_Skeleton.MaleDoll_Normal_HalfDoll_B_Skeleton"}, shieldImpact = "contact", hitWindows = {0.7476,0.9369} },
        },
      },
      ["BP_Monster_MaleDoll_Half_Up_C"] = {
        appearance = { offset={ X=2, Y=-4.440892e-16, Z=-3.6 }, scale={ X=1.2, Y=1.2, Z=1.2 } },
        displayAsset = "/HuaShira/Characters/Monster/MaleDoll/MaleDoll_Half_Up.MaleDoll_Half_Up",
        displayParts = {
        },
        idlePose = "/HuaShira/Characters/Monster/MaleDoll/Anim/MaleDoll_Half_Up/MaleDoll_Half_Up_Battle_Idle.MaleDoll_Half_Up_Battle_Idle",
        moves = {
          { name = "飞扑右挥", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 1.67, impactSeconds = 0.368, pose = {asset="/HuaShira/Characters/Monster/MaleDoll/Anim/MaleDoll_Half_Up/MaleDoll_Half_Up_Attack_01.MaleDoll_Half_Up_Attack_01", start=0.088, impact=0.368, finish=0.628}, shieldImpact = "contact", hitWindows = {0.3675,0.5569} },
          { name = "侧跑打", kind = "special", mult = 1.0, pressure = 1, weight = 120, costShare = 0.2, duration = 3.47, impactSeconds = 1.961, pose = {asset="/HuaShira/Characters/Monster/MaleDoll/Anim/MaleDoll_Half_Up/MaleDoll_Half_Up_Skill_02.MaleDoll_Half_Up_Skill_02", start=1.681, impact=1.961, finish=2.221}, shieldImpact = "contact", hitWindows = {1.9615,2.1508} },
          { name = "飞扑双击", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.2, duration = 2.4, impactSeconds = 0.645, pose = {asset="/HuaShira/Characters/Monster/MaleDoll/Anim/MaleDoll_Half_Up/MaleDoll_Half_Up_Attack_02_A.MaleDoll_Half_Up_Attack_02_A", start=0.365, impact=0.645, finish=0.905}, shieldImpact = "contact", hitWindows = {0.6452,0.7766} },
          { name = "2连击", kind = "special", mult = 0.6, pressure = 0.6, weight = 100, costShare = 0.2, duration = 2.37, impactSeconds = 0.64, pose = {asset="/HuaShira/Characters/Monster/MaleDoll/Anim/MaleDoll_Half_Up/MaleDoll_Half_Up_Attack_03.MaleDoll_Half_Up_Attack_03", start=0.360, impact=0.640, finish=0.900}, shieldImpact = "contact", hitWindows = {0.6396,0.7706,1.4458,1.7794} },
        },
      },
      ["BP_Monster_MaleDoll_Ice_C"] = {
        displayAsset = "/HuaShira/Characters/Monster/MaleDoll/MaleDoll_Metal.MaleDoll_Metal",
        displayParts = {
        },
        idlePose = "/HuaShira/Characters/Monster/MaleDoll/Anim/MaleDoll_Metal/MaleDoll_Metal_Battle_Idle.MaleDoll_Metal_Battle_Idle",
        moves = {
          { name = "黑加红", kind = "normal", mult = 1.0, pressure = 1.0, weight = 200, costShare = 0, duration = 5.17, impactSeconds = 1.074, pose = {asset="/HuaShira/Characters/Monster/MaleDoll/Anim/MaleDoll_Metal/MaleDoll_Metal_Skill_04.MaleDoll_Metal_Skill_04", start=0.794, impact=1.074, finish=1.334}, shieldImpact = "contact" },
          { name = "左滑打人", kind = "special", mult = 0.7, pressure = 0.7, weight = 130, costShare = 0.3, duration = 3.0, impactSeconds = 1.515, pose = {asset="/HuaShira/Characters/Monster/MaleDoll/Anim/MaleDoll_Metal/MaleDoll_Metal_Skill_06.MaleDoll_Metal_Skill_06", start=1.235, impact=1.515, finish=1.775}, shieldImpact = "contact" },
          { name = "右滑前刺", kind = "special", mult = 0.4, pressure = 0.4, weight = 130, costShare = 0.1, duration = 3.33, impactSeconds = 0.528, pose = {asset="/HuaShira/Characters/Monster/MaleDoll/Anim/MaleDoll_Metal/MaleDoll_Metal_Skill_07.MaleDoll_Metal_Skill_07", start=0.248, impact=0.528, finish=0.788}, shieldImpact = "contact" },
          { name = "转圈刺2", kind = "special", mult = 0.5, pressure = 0.5, weight = 120, costShare = 0.2, duration = 4.1, impactSeconds = 0.513, pose = {asset="/HuaShira/Characters/Monster/MaleDoll/Anim/MaleDoll_Metal/MaleDoll_Metal_Attack_03.MaleDoll_Metal_Attack_03", start=0.233, impact=0.513, finish=0.773}, shieldImpact = "contact" },
        },
      },
      ["BP_Monster_MaleDoll_QiangDun_C"] = {
        appearance = { scale={ X=1.3, Y=1.3, Z=1.3 } },
        idlePose = "/HuaShira/Characters/Monster/MaleDoll/Anim/MaleDoll_Spear_Shield/MaleDoll_Spear_Shield_Battle_Idle.MaleDoll_Spear_Shield_Battle_Idle",
        moves = {
          { name = "技能 蓝眼扔盾", kind = "normal", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0, duration = 4.3, impactSeconds = 0.867, pose = {asset="/HuaShira/Characters/Monster/MaleDoll/Anim/MaleDoll_Spear_Shield/MaleDoll_Spear_Shield_Skill_08.MaleDoll_Spear_Shield_Skill_08", start=0.587, impact=0.867, finish=1.127}, shieldImpact = "contact", hitWindows = {0.8669,1.0481} },
          { name = "攻击 二连戳", kind = "special", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0.4, duration = 2.35, impactSeconds = 0.704, pose = {asset="/HuaShira/Characters/Monster/MaleDoll/Anim/MaleDoll_Spear_Shield/MaleDoll_Spear_Shield_Skill_07_A.MaleDoll_Spear_Shield_Skill_07_A", start=0.424, impact=0.704, finish=0.964}, shieldImpact = "contact", hitWindows = {0.7043,0.8369,1.2720,1.4046} },
          { name = "特殊攻击- 枪2连击 1", kind = "special", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0.3, duration = 3.8, impactSeconds = 1.005, pose = {asset="/HuaShira/Characters/Monster/MaleDoll/Anim/MaleDoll_Spear_Shield/MaleDoll_Spear_Shield_SpecialAttack_03_A.MaleDoll_Spear_Shield_SpecialAttack_03_A", start=0.725, impact=1.005, finish=1.265}, shieldImpact = "contact", hitWindows = {1.0055,1.0861,1.5788,1.7038} },
          { name = "枪盾连击 3", kind = "special", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0.3, duration = 3.87, impactSeconds = 0.578, pose = {asset="/HuaShira/Characters/Monster/MaleDoll/Anim/MaleDoll_Spear_Shield/MaleDoll_Spear_Shield_SpecialAttack_03_C.MaleDoll_Spear_Shield_SpecialAttack_03_C", start=0.298, impact=0.578, finish=0.838}, shieldImpact = "contact", hitWindows = {0.5784,0.8497,1.1969,1.4098} },
        },
      },
      ["BP_Monster_MaleDoll_Weaponless_C"] = {
        displayAsset = "/HuaShira/Characters/Monster/MaleDoll/MaleDoll_Normal_HalfDoll_B.MaleDoll_Normal_HalfDoll_B",
        displayParts = {
        },
        idlePose = "/HuaShira/Characters/Monster/MaleDoll/Anim/MaleDoll_Normal_B/MaleDoll_Normal_B_Battle_Idle.MaleDoll_Normal_B_Battle_Idle",
        moves = {
          { name = "踏步挥击+飞扑", kind = "normal", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0, duration = 5.47, impactSeconds = 1.297, pose = {asset="/HuaShira/Characters/Monster/MaleDoll/Anim/MaleDoll_Normal_B/MaleDoll_Normal_B_Attack_01.MaleDoll_Normal_B_Attack_01", start=1.017, impact=1.297, finish=1.557}, shieldImpact = "contact", hitWindows = {1.2972,1.4028,2.2881,2.4010} },
          { name = "踢人", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 3.77, impactSeconds = 0.748, pose = {asset="/HuaShira/Characters/Monster/MaleDoll/Anim/MaleDoll_Normal_B/MaleDoll_Normal_B_Attack_02.MaleDoll_Normal_B_Attack_02", start=0.468, impact=0.748, finish=1.008}, shieldImpact = "contact", hitWindows = {0.7476,0.9369} },
        },
      },
      ["BP_Monster_MaleDoll_YuGu_C"] = {
        displayAsset = "/HuaShira/Characters/Boss/YuGu/YuGu.YuGu",
        displayParts = {
        },
        idlePose = "/HuaShira/Characters/Boss/YuGu/Anim/YuGu_Battle_Idle.YuGu_Battle_Idle",
        moves = {
          { name = "寒冰乐师偶 · 技能 · 05", kind = "normal", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0, duration = 5.48, impactSeconds = 1.041, pose = {asset="/HuaShira/Characters/Boss/YuGu/Anim/YuGu_Skill_05.YuGu_Skill_05", start=0.761, impact=1.041, finish=1.301}, frost = 5.0, shieldImpact = "projectile", hitWindows = {1.0405,1.0739} },
          { name = "寒冰乐师偶 · 右闪攻击", kind = "special", mult = 0.7, pressure = 0.7, weight = 100, costShare = 0.4, duration = 4.58, impactSeconds = 1.61, pose = {asset="/HuaShira/Characters/Boss/YuGu/Anim/YuGu_Skill_07.YuGu_Skill_07", start=1.330, impact=1.610, finish=1.870}, shieldImpact = "contact", hitWindows = {1.6105,1.8349} },
          { name = "寒冰乐师偶 · 技能 · 03", kind = "special", mult = 0.2, pressure = 0.1, weight = 100, costShare = 0.3, duration = 4.53, impactSeconds = 0.711, pose = {asset="/HuaShira/Characters/Boss/YuGu/Anim/YuGu_Skill_03.YuGu_Skill_03", start=0.431, impact=0.711, finish=0.971}, shieldImpact = "projectile", hitWindows = {0.7110,0.7501,1.7630,1.7986} },
          { name = "寒冰乐师偶 · 技能 · 08", kind = "normal", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0, duration = 5.83, impactSeconds = 1.154, pose = {asset="/HuaShira/Characters/Boss/YuGu/Anim/YuGu_Skill_10.YuGu_Skill_10", start=0.874, impact=1.154, finish=1.414}, shieldImpact = "contact", hitWindows = {1.1539,1.2746,1.6116,1.7323,2.2200,2.2534,2.6667,2.7000,3.1366,3.1699} },
        },
      },
    },
    moves = {
      { name = "原地发射-炮台模式", kind = "normal", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0, duration = 3.82, impactSeconds = 0.742, pose = {asset="/HuaShira/Characters/Monster/MaleDoll/Anim/MaleDoll_Cannon/MaleDoll_Cannon_SpecialSkill_04.MaleDoll_Cannon_SpecialSkill_04", start=0.462, impact=0.742, finish=1.002}, shieldImpact = "projectile", hitWindows = {0.7424,1.0672} },
      { name = "后闪打炮-红眼", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.5, duration = 3.7, impactSeconds = 1.024, pose = {asset="/HuaShira/Characters/Monster/MaleDoll/Anim/MaleDoll_Cannon/MaleDoll_Cannon_SpecialSkill_01.MaleDoll_Cannon_SpecialSkill_01", start=0.744, impact=1.024, finish=1.284}, shieldImpact = "projectile", hitWindows = {1.0237,1.3484} },
      { name = "2连打炮", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.5, duration = 4.5, impactSeconds = 1.017, pose = {asset="/HuaShira/Characters/Monster/MaleDoll/Anim/MaleDoll_Cannon/MaleDoll_Cannon_Attack_02.MaleDoll_Cannon_Attack_02", start=0.737, impact=1.017, finish=1.277}, shieldImpact = "projectile", hitWindows = {1.0175,1.2417,1.4923,1.9118} },
      { name = "侧跑打炮", kind = "special", mult = 1.0, pressure = 1.0, weight = 100, costShare = 0.5, duration = 5.38, impactSeconds = 2.3, pose = {asset="/HuaShira/Characters/Monster/MaleDoll/Anim/MaleDoll_Cannon/MaleDoll_Cannon_SpecialSkill_03.MaleDoll_Cannon_SpecialSkill_03", start=2.020, impact=2.300, finish=2.560}, shieldImpact = "projectile", hitWindows = {2.3002,2.5660} },
    },
  },
  ["QiShu"] = {
    name = "灭法之法：寒岁 / 灭法之法：蛊鹤 / 灭法之法：炎茹 / 灭法之法：雷婷",
    actors = { "BP_Monster_QiShu_Bing_C", "BP_Monster_QiShu_Du_C", "BP_Monster_QiShu_Huo_C", "BP_Monster_QiShu_Lei_C" },
    capsules = {
      ["BP_Monster_QiShu_Bing_C"] = {radius=60, height=120},
      ["BP_Monster_QiShu_Du_C"] = {radius=60, height=120},
      ["BP_Monster_QiShu_Huo_C"] = {radius=60, height=120},
      ["BP_Monster_QiShu_Lei_C"] = {radius=60, height=120},
    },
    armorWear = {
      ["BP_Monster_QiShu_Bing_C"] = {contact=0.2},
      ["BP_Monster_QiShu_Du_C"] = {contact=0.2},
      ["BP_Monster_QiShu_Huo_C"] = {contact=0.2},
      ["BP_Monster_QiShu_Lei_C"] = {contact=0.2},
    },
    frostResistances = {
      ["BP_Monster_QiShu_Bing_C"] = {ice=1, duration=1},
      ["BP_Monster_QiShu_Huo_C"] = {ice=-0.3, duration=-0.3},
    },
    lightningResistances = {
      ["BP_Monster_QiShu_Bing_C"] = {damage=-0.3},
      ["BP_Monster_QiShu_Lei_C"] = {damage=1},
    },
    poisonResistances = {
      ["BP_Monster_QiShu_Bing_C"] = {damage=0.3, buildup=0.3},
      ["BP_Monster_QiShu_Du_C"] = {damage=1, buildup=1},
      ["BP_Monster_QiShu_Huo_C"] = {damage=0.3, buildup=0.3},
    },
    codexNames = {
      ["BP_Monster_QiShu_Bing_C"] = "灭法之法：寒岁",
      ["BP_Monster_QiShu_Du_C"] = "灭法之法：蛊鹤",
      ["BP_Monster_QiShu_Huo_C"] = "灭法之法：炎茹",
      ["BP_Monster_QiShu_Lei_C"] = "灭法之法：雷婷",
    },
    codexIcons = {
      ["BP_Monster_QiShu_Bing_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_QiShu_Bing_w.T_BP_Monster_QiShu_Bing_w",
      ["BP_Monster_QiShu_Du_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_QiShu_Du_w.T_BP_Monster_QiShu_Du_w",
      ["BP_Monster_QiShu_Huo_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_QiShu_Huo_w.T_BP_Monster_QiShu_Huo_w",
      ["BP_Monster_QiShu_Lei_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_QiShu_Lei_w.T_BP_Monster_QiShu_Lei_w",
    },
    hpBase = 4000,
    variantHp = {
      ["BP_Monster_QiShu_Du_C"] = 9000.0,
      ["BP_Monster_QiShu_Huo_C"] = 9000.0,
      ["BP_Monster_QiShu_Lei_C"] = 9000.0,
    },
    qiBase = 2000.0,
    variantQi = {
      ["BP_Monster_QiShu_Du_C"] = 2400.0,
      ["BP_Monster_QiShu_Huo_C"] = 2400.0,
      ["BP_Monster_QiShu_Lei_C"] = 2400.0,
    },
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/EliteMonster/QiShu_Du/SkinParts/Bing/SM_Monster_QiShu_Bing_Bodybase.SM_Monster_QiShu_Bing_Bodybase",
    idlePose = "/HuaShira/Characters/EliteMonster/QiShu_Du/Anim/QiShu_Du_Battle_Idle.QiShu_Du_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_R", asset="/HuaShira/Characters/EliteMonster/QiShu_Du/QiShu_Bing_Weapon.QiShu_Bing_Weapon", parent="body", socket="weapon_R" },
      },
      {
        { name="weapon_R", asset="/HuaShira/Characters/EliteMonster/QiShu_Du/QiShu_Du_Weapon.QiShu_Du_Weapon", parent="body", socket="weapon_R" },
      },
      {
        { name="weapon_R", asset="/HuaShira/Characters/EliteMonster/QiShu_Du/QiShu_Huo_Weapon.QiShu_Huo_Weapon", parent="body", socket="weapon_R" },
      },
      {
        { name="weapon_R", asset="/HuaShira/Characters/EliteMonster/QiShu_Du/QiShu_Lei_Weapon.QiShu_Lei_Weapon", parent="body", socket="weapon_R" },
      },
    },
    weaponSet = 1,
    variantWeaponSet = {
      ["BP_Monster_QiShu_Du_C"] = 2,
      ["BP_Monster_QiShu_Huo_C"] = 3,
      ["BP_Monster_QiShu_Lei_C"] = 4,
    },
    displayParts = {
      { name="CA_Monster_QiShu_Bing_cloth02", asset="/HuaShira/Characters/EliteMonster/QiShu_Du/SkinParts/Bing/CA_Monster_QiShu_Bing_cloth02.CA_Monster_QiShu_Bing_cloth02", parent="body", cloth=true },
      { name="CA_Monster_QiShu_Bing_cloth03", asset="/HuaShira/Characters/EliteMonster/QiShu_Du/SkinParts/Bing/CA_Monster_QiShu_Bing_cloth03.CA_Monster_QiShu_Bing_cloth03", parent="body", cloth=true },
      { name="CA_Monster_QiShu_Bing_Hair", asset="/HuaShira/Characters/EliteMonster/QiShu_Du/SkinParts/Bing/CA_Monster_QiShu_Bing_Hair.CA_Monster_QiShu_Bing_Hair", parent="body", cloth=true },
      { name="CA_Monster_QiShu_Bing_cloth01", asset="/HuaShira/Characters/EliteMonster/QiShu_Du/SkinParts/Bing/CA_Monster_QiShu_Bing_cloth01.CA_Monster_QiShu_Bing_cloth01", parent="body", cloth=true },
      { name="meshhead", asset="/HuaShira/Characters/EliteMonster/QiShu_Du/SkinParts/SM_Monster_QiShu_Bing_Du_Head.SM_Monster_QiShu_Bing_Du_Head", parent="body" },
    },
    variants = {
      ["BP_Monster_QiShu_Du_C"] = {
        displayAsset = "/HuaShira/Characters/EliteMonster/QiShu_Du/SkinParts/Du/SM_Monster_QiShu_Du_Bodybase.SM_Monster_QiShu_Du_Bodybase",
        displayParts = {
          { name="CA_Monster_QiShu_Du_Hair", asset="/HuaShira/Characters/EliteMonster/QiShu_Du/SkinParts/Du/CA_Monster_QiShu_Du_Hair.CA_Monster_QiShu_Du_Hair", parent="body", cloth=true },
          { name="CA_Monster_QiShu_Bing_cloth04", asset="/HuaShira/Characters/EliteMonster/QiShu_Du/SkinParts/Du/CA_Monster_QiShu_Bing_cloth04.CA_Monster_QiShu_Bing_cloth04", parent="body", cloth=true },
          { name="CA_Monster_QiShu_Bing_cloth05", asset="/HuaShira/Characters/EliteMonster/QiShu_Du/SkinParts/Du/CA_Monster_QiShu_Bing_cloth05.CA_Monster_QiShu_Bing_cloth05", parent="body", cloth=true },
          { name="meshhead", asset="/HuaShira/Characters/EliteMonster/QiShu_Du/SkinParts/SM_Monster_QiShu_Bing_Du_Head.SM_Monster_QiShu_Bing_Du_Head", parent="body" },
          { name="CA_Monster_QiShu_Bing_cloth06", asset="/HuaShira/Characters/EliteMonster/QiShu_Du/SkinParts/Du/CA_Monster_QiShu_Bing_cloth06.CA_Monster_QiShu_Bing_cloth06", parent="body", cloth=true },
        },
        idlePose = "/HuaShira/Characters/EliteMonster/QiShu_Du/Anim/QiShu_Du_Battle_Idle.QiShu_Du_Battle_Idle",
        moves = {
          { name = "毒加特林", kind = "special", mult = 0.1, pressure = 0.2, weight = 100, costShare = 0.041666666666666664, duration = 5.51, impactSeconds = 1.48, pose = {asset="/HuaShira/Characters/EliteMonster/QiShu_Du/Anim/QiShu_Du_Skill_08.QiShu_Du_Skill_08", start=1.039, impact=1.319, finish=3.416}, toxin = 0.2, poison = 0.5, shieldImpact = "projectile", ground = {radius=200, blastRadius=350, interval=0.2, toxin=0.06, poison=0.11, cooldown=18, aimAt=3.156, firstDelay=0.15, lastDelay=14.846}, contacts = {{impactSeconds=2.860, poseTime=2.805, mult=0.1, pressure=0.2, poison=0.5, toxin=0.2}, {impactSeconds=3.760, poseTime=3.156, mult=1.0, pressure=1.0, poison=3, toxin=1}} },
          { name = "毒子弹", kind = "special", mult = 0.1, pressure = 0.2, weight = 100, costShare = 0.041666666666666664, duration = 6.17, impactSeconds = 0.88, pose = {asset="/HuaShira/Characters/EliteMonster/QiShu_Lei/Anim/LeiTing_Battle_Skill_04.LeiTing_Battle_Skill_04", start=0.719, impact=0.999, finish=3.503, bodyRig="/HuaShira/Characters/EliteMonster/QiShu_Du/QiShu_Du_Skeleton.QiShu_Du_Skeleton", sourceRig="/HuaShira/Characters/EliteMonster/QiShu_Lei/QiShu_Lei_Skeleton.QiShu_Lei_Skeleton"}, toxin = 0.2, poison = 0.5, shieldImpact = "projectile", contacts = {{impactSeconds=1.166, poseTime=1.249, mult=0.1, pressure=0.2, poison=0.5, toxin=0.2}, {impactSeconds=1.391, poseTime=1.483, mult=0.1, pressure=0.2, poison=0.5, toxin=0.2}, {impactSeconds=1.835, poseTime=1.907, mult=0.1, pressure=0.2, poison=0.5, toxin=0.2}, {impactSeconds=2.227, poseTime=2.281, mult=0.1, pressure=0.2, poison=0.5, toxin=0.2}, {impactSeconds=2.365, poseTime=2.422, mult=0.1, pressure=0.2, poison=0.5, toxin=0.2}, {impactSeconds=2.662, poseTime=2.727, mult=0.1, pressure=0.2, poison=0.5, toxin=0.2}, {impactSeconds=2.975, poseTime=3.020, mult=0.1, pressure=0.2, poison=0.5, toxin=0.2}, {impactSeconds=3.195, poseTime=3.243, mult=0.1, pressure=0.2, poison=0.5, toxin=0.2}} },
        },
      },
      ["BP_Monster_QiShu_Huo_C"] = {
        displayAsset = "/HuaShira/Characters/EliteMonster/QiShu_Lei/SkinParts/Huo/SM_QiShu_Huo_Body.SM_QiShu_Huo_Body",
        displayParts = {
          { name="CA_QiShu_Huo_cloth_02", asset="/HuaShira/Characters/EliteMonster/QiShu_Lei/SkinParts/Huo/CA_QiShu_Huo_cloth_02.CA_QiShu_Huo_cloth_02", parent="body", cloth=true },
          { name="CA_SM_QiShu_Lei_cloth_render04", asset="/HuaShira/Characters/EliteMonster/QiShu_Lei/SkinParts/Huo/CA_SM_QiShu_Lei_cloth_render04.CA_SM_QiShu_Lei_cloth_render04", parent="body", cloth=true },
          { name="CA_SM_QiShu_Lei_cloth_render05", asset="/HuaShira/Characters/EliteMonster/QiShu_Lei/SkinParts/Huo/CA_SM_QiShu_Lei_cloth_render05.CA_SM_QiShu_Lei_cloth_render05", parent="body", cloth=true },
          { name="CA_SM_QiShu_Lei_Hair1", asset="/HuaShira/Characters/EliteMonster/QiShu_Lei/SkinParts/Huo/CA_SM_QiShu_Lei_Hair1.CA_SM_QiShu_Lei_Hair1", parent="body", cloth=true },
          { name="meshhead", asset="/HuaShira/Characters/EliteMonster/QiShu_Lei/SkinParts/SM_QiShu_Lei_Head.SM_QiShu_Lei_Head", parent="body" },
          { name="CA_QiShu_Huo_cloth_01", asset="/HuaShira/Characters/EliteMonster/QiShu_Lei/SkinParts/Huo/CA_QiShu_Huo_cloth_01.CA_QiShu_Huo_cloth_01", parent="body", cloth=true },
        },
        idlePose = "/HuaShira/Characters/EliteMonster/QiShu_Lei/Anim/LeiTing_Battle_Idle.LeiTing_Battle_Idle",
        moves = {
          { name = "红眼火圈", kind = "normal", mult = 0.2, pressure = 0.3, weight = 200, costShare = 0.041666666666666664, duration = 4.43, impactSeconds = 0.819, pose = {asset="/HuaShira/Characters/EliteMonster/QiShu_Lei/Anim/LeiTing_Battle_Skill_06.LeiTing_Battle_Skill_06", start=0.539, impact=0.819, finish=1.079}, fire = 0.1, hitWindows = {0.8015,1.3996} },
          { name = "火球加特林", kind = "special", mult = 0.0, pressure = 0.5, weight = 100, costShare = 0.041666666666666664, duration = 6.17, impactSeconds = 1.226, pose = {asset="/HuaShira/Characters/EliteMonster/QiShu_Lei/Anim/LeiTing_Battle_Skill_04.LeiTing_Battle_Skill_04", start=0.946, impact=1.226, finish=1.486}, fire = 0.5, shieldImpact = "projectile", hitWindows = {1.2257,3.9265} },
          { name = "追踪爆炸", kind = "normal", mult = 0.5, pressure = 1.0, weight = 100, costShare = 0.041666666666666664, duration = 6.17, impactSeconds = 1.265, pose = {asset="/HuaShira/Characters/EliteMonster/QiShu_Lei/Anim/LeiTing_Battle_Skill_04.LeiTing_Battle_Skill_04", start=0.985, impact=1.265, finish=1.525}, fire = 0.5, shieldImpact = "projectile", hitWindows = {1.2655,3.7815} },
        },
      },
      ["BP_Monster_QiShu_Lei_C"] = {
        displayAsset = "/HuaShira/Characters/EliteMonster/QiShu_Lei/SkinParts/Lei/SM_QiShu_Lei_Body.SM_QiShu_Lei_Body",
        displayParts = {
          { name="CA_QiShu_Lei_cloth02", asset="/HuaShira/Characters/EliteMonster/QiShu_Lei/SkinParts/Lei/CA_QiShu_Lei_cloth02.CA_QiShu_Lei_cloth02", parent="body", cloth=true },
          { name="CA_QiShu_Lei_cloth_01", asset="/HuaShira/Characters/EliteMonster/QiShu_Lei/SkinParts/Lei/CA_QiShu_Lei_cloth_01.CA_QiShu_Lei_cloth_01", parent="body", cloth=true },
          { name="CA_SM_QiShu_Lei_cloth_render02", asset="/HuaShira/Characters/EliteMonster/QiShu_Lei/SkinParts/Lei/CA_SM_QiShu_Lei_cloth_render02.CA_SM_QiShu_Lei_cloth_render02", parent="body", cloth=true },
          { name="CA_SM_QiShu_Lei_cloth_render03", asset="/HuaShira/Characters/EliteMonster/QiShu_Lei/SkinParts/Lei/CA_SM_QiShu_Lei_cloth_render03.CA_SM_QiShu_Lei_cloth_render03", parent="body", cloth=true },
          { name="CA_SM_QiShu_Lei_Hair", asset="/HuaShira/Characters/EliteMonster/QiShu_Lei/SkinParts/Lei/CA_SM_QiShu_Lei_Hair.CA_SM_QiShu_Lei_Hair", parent="body", cloth=true },
          { name="meshhead", asset="/HuaShira/Characters/EliteMonster/QiShu_Lei/SkinParts/SM_QiShu_Lei_Head.SM_QiShu_Lei_Head", parent="body" },
        },
        idlePose = "/HuaShira/Characters/EliteMonster/QiShu_Lei/Anim/LeiTing_Battle_Idle.LeiTing_Battle_Idle",
        moves = {
          { name = "近战打你", kind = "normal", mult = 0.5, pressure = 1, weight = 500, costShare = 0.041666666666666664, duration = 5.28, impactSeconds = 0.851, pose = {asset="/HuaShira/Characters/EliteMonster/QiShu_Lei/Anim/LeiTing_Battle_Skill_07.LeiTing_Battle_Skill_07", start=0.571, impact=0.851, finish=1.111}, shieldImpact = "contact", hitWindows = {0.8505,1.1291,1.3924,1.6710,3.4507,3.4841} },
          { name = "分身攻击", kind = "special", mult = 0.5, pressure = 1.0, weight = 1000, costShare = 0.041666666666666664, duration = 6.17, impactSeconds = 1.916, pose = {asset="/HuaShira/Characters/EliteMonster/QiShu_Lei/Anim/LeiTing_Battle_Dodge_B.LeiTing_Battle_Dodge_B", start=1.636, impact=1.916, finish=2.176}, shieldImpact = "projectile" },
          { name = "瞬移", kind = "normal", mult = 0.5, pressure = 1.0, weight = 100, costShare = 0.041666666666666664, duration = 3.2, impactSeconds = 1.504, pose = {asset="/HuaShira/Characters/EliteMonster/QiShu_Du/Anim/QiShu_Du_Skill_06.QiShu_Du_Skill_06", start=1.224, impact=1.504, finish=1.764, bodyRig="/HuaShira/Characters/EliteMonster/QiShu_Lei/QiShu_Lei_Skeleton.QiShu_Lei_Skeleton", sourceRig="/HuaShira/Characters/EliteMonster/QiShu_Du/QiShu_Du_Skeleton.QiShu_Du_Skeleton"}, shieldImpact = "projectile", hitWindows = {1.5041,1.5375} },
        },
      },
    },
    moves = {
      { name = "红枪", kind = "normal", mult = 1.0, pressure = 1.0, weight = 200, costShare = 0, duration = 4.97, impactSeconds = 0.992, pose = {asset="/HuaShira/Characters/EliteMonster/QiShu_Du/Anim/QiShu_Du_Skill_04.QiShu_Du_Skill_04", start=0.712, impact=0.992, finish=1.252}, ice = 1.0, frost = 1.5, shieldImpact = "projectile", hitWindows = {0.9924,1.0257,1.1390,1.1724,1.3342,1.3675,1.5025,1.5358} },
      { name = "蓝眼冰球", kind = "special", mult = 0.3, pressure = 0.3, weight = 200, costShare = 0.2, duration = 3.03, impactSeconds = 1.218, pose = {asset="/HuaShira/Characters/EliteMonster/QiShu_Du/Anim/QiShu_Du_Skill_03.QiShu_Du_Skill_03", start=0.938, impact=1.218, finish=1.478}, frost = 2.0, shieldImpact = "projectile" },
      { name = "右跑冰锥", kind = "special", mult = 0.1, pressure = 0.5, weight = 100, costShare = 0.1, duration = 5.37, impactSeconds = 0.542, pose = {asset="/HuaShira/Characters/EliteMonster/QiShu_Du/Anim/QiShu_Du_Skill_01.QiShu_Du_Skill_01", start=0.262, impact=0.542, finish=0.802}, frost = 1.0, shieldImpact = "projectile", hitWindows = {0.5421,0.5754,0.7350,0.7683,1.0111,1.0445,1.2264,1.2597} },
    },
  },
  ["YingMei"] = {
    name = "影魅杀手 / 赤影骨刃：囚锋",
    actors = { "BP_Monster_YingMei_Base_C", "BP_Monster_YingMei_Cyan_C", "BP_Monster_YingMei_RedShadowBoneBlade_C", "BP_Monster_YingMei_RedSummonSelf_C" },
    capsules = {
      ["BP_Monster_YingMei_Cyan_C"] = {radius=66, height=120},
      ["BP_Monster_YingMei_RedShadowBoneBlade_C"] = {radius=54.6, height=124.8},
      ["BP_Monster_YingMei_RedSummonSelf_C"] = {radius=54.6, height=124.8},
    },
    armorWear = {
      ["BP_Monster_YingMei_Cyan_C"] = {contact=0.2},
      ["BP_Monster_YingMei_RedShadowBoneBlade_C"] = {contact=0.2},
      ["BP_Monster_YingMei_RedSummonSelf_C"] = {contact=0.2},
    },
    bloodResistances = {
      ["BP_Monster_YingMei_Cyan_C"] = {small=0.3, burst=0.3},
      ["BP_Monster_YingMei_RedShadowBoneBlade_C"] = {small=0.3, burst=0.3},
      ["BP_Monster_YingMei_RedSummonSelf_C"] = {small=0.3, burst=0.3},
    },
    poisonResistances = {
      ["BP_Monster_YingMei_Cyan_C"] = {damage=0.3, buildup=0.3},
      ["BP_Monster_YingMei_RedShadowBoneBlade_C"] = {damage=0.3, buildup=0.3},
      ["BP_Monster_YingMei_RedSummonSelf_C"] = {damage=0.3, buildup=0.3},
    },
    codexNames = {
      ["BP_Monster_YingMei_Cyan_C"] = "影魅杀手",
      ["BP_Monster_YingMei_RedShadowBoneBlade_C"] = "赤影骨刃：囚锋",
    },
    codexIcons = {
      ["BP_Monster_YingMei_Cyan_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_YingMei_w.T_BP_Monster_YingMei_w",
      ["BP_Monster_YingMei_RedShadowBoneBlade_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_YingMei_RedShadowBoneBlade_w.T_BP_Monster_YingMei_RedShadowBoneBlade_w",
    },
    remnantClasses = {
      ["/PBZCombatAsset/ActorData/Mobs/YingMei/BP_Monster_YingMei_Cyan.BP_Monster_YingMei_Cyan_C"] = "影魅杀手",
    },
    trainerRegions = {
      ["BP_Monster_YingMei_Cyan_C"] = "XiMeng",
    },
    hpBase = 1500,
    variantHp = {
      ["BP_Monster_YingMei_RedShadowBoneBlade_C"] = 9000.0,
      ["BP_Monster_YingMei_RedSummonSelf_C"] = 8000.0,
    },
    qiBase = 900.0,
    variantQi = {
      ["BP_Monster_YingMei_Base_C"] = 0,
      ["BP_Monster_YingMei_RedShadowBoneBlade_C"] = 2400.0,
      ["BP_Monster_YingMei_RedSummonSelf_C"] = 2000.0,
    },
    pressureBase = 70.0,
    variantPressure = {
      ["BP_Monster_YingMei_Base_C"] = 0,
      ["BP_Monster_YingMei_RedShadowBoneBlade_C"] = 100.0,
      ["BP_Monster_YingMei_RedSummonSelf_C"] = 100.0,
    },
    attackBase = 70.0,
    variantAttack = {
      ["BP_Monster_YingMei_Base_C"] = 0,
      ["BP_Monster_YingMei_RedShadowBoneBlade_C"] = 100.0,
      ["BP_Monster_YingMei_RedSummonSelf_C"] = 100.0,
    },
    inflictionBase = 1000.0,
    variantInfliction = {
      ["BP_Monster_YingMei_Base_C"] = 0,
      ["BP_Monster_YingMei_RedShadowBoneBlade_C"] = 1200.0,
      ["BP_Monster_YingMei_RedSummonSelf_C"] = 1200.0,
    },
    displayAsset = "/HuaShira/Characters/EliteMonster/YingMei/SkinParts/YingMei_Chi_Body.YingMei_Chi_Body",
    idlePose = "/HuaShira/Characters/EliteMonster/YingMei/Anim/YingMei_Chi_Battle_Idle.YingMei_Chi_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r", asset="/HuaShira/Characters/EliteMonster/YingMei/Weapon/YingMei_Qing_Weapon.YingMei_Qing_Weapon", parent="body", socket="weapon_r", scale3D={ X=1.2, Y=1.2, Z=1.2 } },
        { name="weapon_l", asset="/HuaShira/Characters/EliteMonster/YingMei/Weapon/YingMei_Qing_Weapon.YingMei_Qing_Weapon", parent="body", socket="weapon_l", scale3D={ X=1.2, Y=1.2, Z=1.2 } },
        { name="PT_HeadSword", asset="/HuaShira/Characters/EliteMonster/YingMei/Weapon/YingMei_Qing_Weapon_Sword.YingMei_Qing_Weapon_Sword", parent="body", socket="PT_HeadSword", scale3D={ X=1.3, Y=1.3, Z=1.3 } },
      },
      {
        { name="weapon_r", asset="/HuaShira/Characters/EliteMonster/YingMei/Weapon/YingMei_Chi_Weapon.YingMei_Chi_Weapon", parent="body", socket="weapon_r", scale3D={ X=1.1, Y=1.1, Z=1.1 } },
        { name="weapon_l", asset="/HuaShira/Characters/EliteMonster/YingMei/Weapon/YingMei_Chi_Weapon.YingMei_Chi_Weapon", parent="body", socket="weapon_l", scale3D={ X=1.1, Y=1.1, Z=1.1 } },
        { name="PT_HeadSword", asset="/HuaShira/Characters/EliteMonster/YingMei/Weapon/YingMei_Chi_Weapon_Sword.YingMei_Chi_Weapon_Sword", parent="body", socket="PT_HeadSword", scale3D={ X=1.2, Y=1.2, Z=1.2 } },
      },
    },
    weaponSet = 1,
    variantWeaponSet = {
      ["BP_Monster_YingMei_RedShadowBoneBlade_C"] = 2,
    },
    displayParts = {
      { name="BreakSword", asset="/HuaShira/Characters/EliteMonster/YingMei/Weapon/YingMei_Chi_BreakSword.YingMei_Chi_BreakSword", parent="body", socket="PT_HeadSword" },
      { name="CA_YingMeiChi_Cloth01", asset="/HuaShira/Characters/EliteMonster/YingMei/SkinParts/CA_YingMeiChi_Cloth01.CA_YingMeiChi_Cloth01", parent="body", cloth=true },
      { name="CA_YingMeiChi_Cloth02", asset="/HuaShira/Characters/EliteMonster/YingMei/SkinParts/CA_YingMeiChi_Cloth02.CA_YingMeiChi_Cloth02", parent="body", cloth=true },
    },
    moves = {
      { name = "2连砍-血剑-黑光", kind = "normal", mult = 1.0, pressure = 1, weight = 200, costShare = 0, duration = 6.85, impactSeconds = 2.566, pose = {asset="/HuaShira/Characters/EliteMonster/YingMei/Anim/YingMei_Chi_Skill_05.YingMei_Chi_Skill_05", start=2.286, impact=2.566, finish=2.826}, shieldImpact = "contact", hitWindows = {2.5661,2.7764,3.3973,3.5851} },
      { name = "左闪3连击+发波", kind = "special", mult = 0.6, pressure = 0.6, weight = 120, costShare = 0.2, duration = 3.98, impactSeconds = 0.467, pose = {asset="/HuaShira/Characters/EliteMonster/YingMei/Anim/YingMei_Chi_Skill_11.YingMei_Chi_Skill_11", start=0.263, impact=0.543, finish=2.548}, shieldImpact = "contact", travelCm = 121.27, hitWindows = {0.4670,0.6129,0.6790,0.8130,0.8540,1.0446,1.0480,1.2253,2.0720,2.2436}, contacts = {{impactSeconds=0.679, poseTime=0.765, mult=0.6, pressure=0.6, travelCm=193.09}, {impactSeconds=0.854, poseTime=0.944, mult=0.6, pressure=0.6, travelCm=268.24}, {impactSeconds=1.048, poseTime=1.139, mult=0.6, pressure=0.6, travelCm=272.21}, {impactSeconds=2.072, poseTime=2.284, mult=1.0, pressure=1.0, shieldImpact="projectile", bleed=1, travelCm=353.31}, {impactSeconds=2.072, poseTime=2.288, mult=1.0, pressure=1.0, shieldImpact="projectile", bleed=1, travelCm=353.31}} },
      { name = "前冲1击 02", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 3.27, impactSeconds = 0.685, pose = {asset="/HuaShira/Characters/EliteMonster/YingMei/Anim/YingMei_Chi_Skill_03_A.YingMei_Chi_Skill_03_A", start=0.405, impact=0.685, finish=0.945}, shieldImpact = "contact", hitWindows = {0.6849,0.8742} },
      { name = "特殊攻击-前冲1击 02", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 3.27, impactSeconds = 0.685, pose = {asset="/HuaShira/Characters/EliteMonster/YingMei/Anim/YingMei_Chi_Skill_03_A.YingMei_Chi_Skill_03_A", start=0.405, impact=0.685, finish=0.945}, shieldImpact = "contact", hitWindows = {0.6849,0.8742} },
    },
  },
  ["YuBi"] = {
    name = "廿一号.剑偶：“玉璧”",
    actors = { "BP_Monster_YuBi_C", "BP_Monster_YuBi_LengTu_C", "BP_Monster_YuBi_Stand_C" },
    capsules = {
      ["BP_Monster_YuBi_C"] = {radius=40, height=130},
      ["BP_Monster_YuBi_LengTu_C"] = {radius=40, height=130},
      ["BP_Monster_YuBi_Stand_C"] = {radius=40, height=130},
    },
    armorWear = {
      ["BP_Monster_YuBi_C"] = {contact=0.3},
      ["BP_Monster_YuBi_LengTu_C"] = {contact=0.3},
      ["BP_Monster_YuBi_Stand_C"] = {contact=0.3},
    },
    bloodResistances = {
      ["BP_Monster_YuBi_C"] = {small=1, damage=1, nonMeat=true},
      ["BP_Monster_YuBi_LengTu_C"] = {small=1, burst=1, nonMeat=true},
      ["BP_Monster_YuBi_Stand_C"] = {small=1, damage=1, nonMeat=true},
    },
    frostResistances = {
      ["BP_Monster_YuBi_LengTu_C"] = {ice=0.3, duration=0.3},
    },
    lightningResistances = {
      ["BP_Monster_YuBi_C"] = {damage=1},
      ["BP_Monster_YuBi_LengTu_C"] = {damage=-0.16},
      ["BP_Monster_YuBi_Stand_C"] = {damage=1},
    },
    poisonResistances = {
      ["BP_Monster_YuBi_LengTu_C"] = {damage=1, buildup=1},
    },
    codexIcons = {
      ["BP_Monster_YuBi_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_YuBi_w.T_BP_Monster_YuBi_w",
    },
    hpBase = 10000,
    variantHp = {
      ["BP_Monster_YuBi_LengTu_C"] = 4500.0,
      ["BP_Monster_YuBi_Stand_C"] = 9000.0,
    },
    qiBase = 2400.0,
    variantQi = {
      ["BP_Monster_YuBi_LengTu_C"] = 1200.0,
    },
    pressureBase = 100.0,
    variantPressure = {
      ["BP_Monster_YuBi_LengTu_C"] = 70.0,
    },
    attackBase = 100.0,
    variantAttack = {
      ["BP_Monster_YuBi_LengTu_C"] = 70.0,
    },
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/Boss/YuBi/SkinParts/YuBi_Body.YuBi_Body",
    idlePose = "/HuaShira/Characters/Boss/YuBi/Anim/YuBi_Battle_Idle.YuBi_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/Boss/YuBi/Weapon/YuBi_Weapon.YuBi_Weapon", parent="body", socket="weapon_r_Socket", scale3D={ X=1.5, Y=1.5, Z=1.5 } },
        { name="weapon_l_Socket", asset="/HuaShira/Characters/Boss/YuBi/Weapon/YuBi_Weapon.YuBi_Weapon", parent="body", socket="weapon_l_Socket", scale3D={ X=1.5, Y=1.5, Z=1.5 } },
      },
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/Boss/YuBi/Weapon/YuBi_Weapon.YuBi_Weapon", parent="body", socket="weapon_r_Socket", materials={ [0]="/PBZVFXPack/VFX/BattleFX/YuBi/Assets/MI_FX_YuBi_Stand_Weapon_001.MI_FX_YuBi_Stand_Weapon_001" }, scale3D={ X=1.5, Y=1.5, Z=1.5 } },
        { name="weapon_l_Socket", asset="/HuaShira/Characters/Boss/YuBi/Weapon/YuBi_Weapon.YuBi_Weapon", parent="body", socket="weapon_l_Socket", materials={ [0]="/PBZVFXPack/VFX/BattleFX/YuBi/Assets/MI_FX_YuBi_Stand_Weapon_001.MI_FX_YuBi_Stand_Weapon_001" }, scale3D={ X=1.5, Y=1.5, Z=1.5 } },
      },
    },
    weaponSet = 1,
    variantWeaponSet = {
      ["BP_Monster_YuBi_Stand_C"] = 2,
    },
    displayParts = {
      { name="CA_YuBi_Cloth01", asset="/HuaShira/Characters/Boss/YuBi/SkinParts/CA_YuBi_Cloth01.CA_YuBi_Cloth01", parent="body", cloth=true },
      { name="YuBi_Head", asset="/HuaShira/Characters/Boss/YuBi/SkinParts/YuBi_Head.YuBi_Head", parent="body" },
      { name="CA_YuBi_Hair01", asset="/HuaShira/Characters/Boss/YuBi/SkinParts/CA_YuBi_Hair01.CA_YuBi_Hair01", parent="body", cloth=true },
      { name="CA_YuBi_Cloth02", asset="/HuaShira/Characters/Boss/YuBi/SkinParts/CA_YuBi_Cloth02.CA_YuBi_Cloth02", parent="body", cloth=true },
    },
    moves = {
      { name = "大连段风", kind = "normal", mult = 0.6, pressure = 0.6, weight = 200, costShare = 0, duration = 5.12, impactSeconds = 0.817, pose = {asset="/HuaShira/Characters/Boss/YuBi/Anim/YuBi_Skill_11.YuBi_Skill_11", start=0.537, impact=0.817, finish=1.077}, shieldImpact = "contact", hitWindows = {0.8169,0.9224,1.0095,1.1313,1.3277,2.2694,3.1988,3.2846,3.4433,3.5489} },
      { name = "零帧二连", kind = "special", mult = 0.5, pressure = 0.5, weight = 200, costShare = 0.3, duration = 1.8, impactSeconds = 0.288, pose = {asset="/HuaShira/Characters/Boss/YuBi/Anim/YuBi_Attack_01_A.YuBi_Attack_01_A", start=0.008, impact=0.288, finish=0.548}, shieldImpact = "contact", hitWindows = {0.2878,0.3895,0.4487,0.5582} },
      { name = "特殊攻击-小跳劈", kind = "special", mult = 1.0, pressure = 1, weight = 150, costShare = 0.3, duration = 3.17, impactSeconds = 0.871, pose = {asset="/HuaShira/Characters/Boss/YuBi/Anim/YuBi_Skill_13.YuBi_Skill_13", start=0.591, impact=0.871, finish=1.131}, shieldImpact = "contact", hitWindows = {0.8706,0.9761} },
      { name = "特殊攻击-三连重戳", kind = "special", mult = 0.6, pressure = 0.6, weight = 150, costShare = 0.3, duration = 3.63, impactSeconds = 0.489, pose = {asset="/HuaShira/Characters/Boss/YuBi/Anim/YuBi_Skill_08.YuBi_Skill_08", start=0.209, impact=0.489, finish=0.749}, shieldImpact = "contact", hitWindows = {0.4893,0.5949,1.1252,1.2308,1.6223,1.7622} },
    },
  },
  ["YuCong"] = {
    name = "“玉琮”：寒冰 / 三张脸的诡异魔偶 / “玉琮”：混沌 / 卅四号.混沌魔偶：“玉琮” / “玉琮”：钢刃",
    actors = { "BP_Monster_YuCong_C", "BP_Monster_YuCong_Bing_C", "BP_Monster_YuCong_FirstTime_C", "BP_Monster_YuCong_HunDun_C", "BP_Monster_YuCong_P1_C", "BP_Monster_YuCong_WuLi_C" },
    capsules = {
      ["BP_Monster_YuCong_Bing_C"] = {radius=63, height=147},
      ["BP_Monster_YuCong_C"] = {radius=63, height=147},
      ["BP_Monster_YuCong_FirstTime_C"] = {radius=63, height=147},
      ["BP_Monster_YuCong_HunDun_C"] = {radius=63, height=147},
      ["BP_Monster_YuCong_P1_C"] = {radius=63, height=147},
      ["BP_Monster_YuCong_WuLi_C"] = {radius=63, height=147},
    },
    armorWear = {
      ["BP_Monster_YuCong_Bing_C"] = {contact=0.3},
      ["BP_Monster_YuCong_C"] = {contact=0.3},
      ["BP_Monster_YuCong_FirstTime_C"] = {contact=0.3},
      ["BP_Monster_YuCong_HunDun_C"] = {contact=0.3},
      ["BP_Monster_YuCong_P1_C"] = {contact=0.3},
      ["BP_Monster_YuCong_WuLi_C"] = {contact=0.3},
    },
    bloodResistances = {
      ["BP_Monster_YuCong_Bing_C"] = {small=1, burst=1, nonMeat=true},
      ["BP_Monster_YuCong_C"] = {small=1, burst=1, nonMeat=true},
      ["BP_Monster_YuCong_FirstTime_C"] = {small=1, burst=1, nonMeat=true},
      ["BP_Monster_YuCong_HunDun_C"] = {small=1, burst=1, nonMeat=true},
      ["BP_Monster_YuCong_P1_C"] = {small=1, burst=1, nonMeat=true},
      ["BP_Monster_YuCong_WuLi_C"] = {small=1, burst=1, nonMeat=true},
    },
    frostResistances = {
      ["BP_Monster_YuCong_Bing_C"] = {ice=1, duration=1},
      ["BP_Monster_YuCong_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_YuCong_FirstTime_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_YuCong_HunDun_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_YuCong_P1_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_YuCong_WuLi_C"] = {ice=0.3, duration=0.3},
    },
    lightningResistances = {
      ["BP_Monster_YuCong_Bing_C"] = {damage=-0.3},
      ["BP_Monster_YuCong_C"] = {damage=-0.16},
      ["BP_Monster_YuCong_FirstTime_C"] = {damage=-0.16},
      ["BP_Monster_YuCong_P1_C"] = {damage=-0.16},
      ["BP_Monster_YuCong_WuLi_C"] = {damage=-0.16},
    },
    poisonResistances = {
      ["BP_Monster_YuCong_Bing_C"] = {damage=1, buildup=1},
      ["BP_Monster_YuCong_C"] = {damage=1, buildup=1},
      ["BP_Monster_YuCong_FirstTime_C"] = {damage=1, buildup=1},
      ["BP_Monster_YuCong_HunDun_C"] = {damage=1, buildup=1},
      ["BP_Monster_YuCong_P1_C"] = {damage=1, buildup=1},
      ["BP_Monster_YuCong_WuLi_C"] = {damage=1, buildup=1},
    },
    codexNames = {
      ["BP_Monster_YuCong_Bing_C"] = "“玉琮”：寒冰",
      ["BP_Monster_YuCong_FirstTime_C"] = "三张脸的诡异魔偶",
      ["BP_Monster_YuCong_HunDun_C"] = "“玉琮”：混沌",
      ["BP_Monster_YuCong_P1_C"] = "卅四号.混沌魔偶：“玉琮”",
      ["BP_Monster_YuCong_WuLi_C"] = "“玉琮”：钢刃",
    },
    codexIcons = {
      ["BP_Monster_YuCong_Bing_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_YuCong_Bing_w.T_BP_Monster_YuCong_Bing_w",
      ["BP_Monster_YuCong_FirstTime_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_YuCong_FirstTime_w.T_BP_Monster_YuCong_FirstTime_w",
      ["BP_Monster_YuCong_HunDun_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_YuCong_HunDun_w.T_BP_Monster_YuCong_HunDun_w",
      ["BP_Monster_YuCong_P1_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_YuCong_P1_w.T_BP_Monster_YuCong_P1_w",
      ["BP_Monster_YuCong_WuLi_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_YuCong_WuLi_w.T_BP_Monster_YuCong_WuLi_w",
    },
    hpBase = 6000,
    variantHp = {
      ["BP_Monster_YuCong_C"] = 12000.0,
      ["BP_Monster_YuCong_FirstTime_C"] = 9000.0,
      ["BP_Monster_YuCong_P1_C"] = 10000.0,
    },
    qiBase = 1300.0,
    variantQi = {
      ["BP_Monster_YuCong_C"] = 3000.0,
      ["BP_Monster_YuCong_FirstTime_C"] = 2400.0,
      ["BP_Monster_YuCong_HunDun_C"] = 1500.0,
      ["BP_Monster_YuCong_P1_C"] = 2400.0,
      ["BP_Monster_YuCong_WuLi_C"] = 1500.0,
    },
    pressureBase = 100.0,
    attackBase = 100.0,
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/Boss/YuCong/SkinParts/YuCong_Body.YuCong_Body",
    idlePose = "/HuaShira/Characters/Boss/YuCong/Anim/YuCong_WuLi/YuCong_WuLi_Battle_Idle.YuCong_WuLi_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_rSocket", asset="/HuaShira/Characters/Boss/YuCong/Weapon/YuCong_Weapon.YuCong_Weapon", parent="body", socket="weapon_rSocket" },
      },
    },
    displayParts = {
      { name="MaskLeft", asset="/HuaShira/Characters/Boss/YuCong/Masks/YuCong_Mask_Left.YuCong_Mask_Left", parent="body", socket="mask_left" },
      { name="MaskMiddle", asset="/HuaShira/Characters/Boss/YuCong/Masks/YuCong_Mask_Middle.YuCong_Mask_Middle", parent="body", socket="mask_middle" },
      { name="MaskRight", asset="/HuaShira/Characters/Boss/YuCong/Masks/YuCong_Mask_Right.YuCong_Mask_Right", parent="body", socket="mask_right" },
      { name="CA_YuCong_Hair01", asset="/HuaShira/Characters/Boss/YuCong/SkinParts/CA_YuCong_Hair01.CA_YuCong_Hair01", parent="body", cloth=true },
      { name="CA_YuCong_Cloth01", asset="/HuaShira/Characters/Boss/YuCong/SkinParts/CA_YuCong_Cloth01.CA_YuCong_Cloth01", parent="body", cloth=true },
    },
    moves = {
      { name = "突进斩", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 2.0, impactSeconds = 0.83, pose = {asset="/HuaShira/Characters/Boss/YuCong/Anim/YuCong_WuLi/YuCong_WuLi_Skill_02_A.YuCong_WuLi_Skill_02_A", start=0.550, impact=0.830, finish=1.090}, shieldImpact = "contact", hitWindows = {0.8296,0.9796} },
      { name = "右闪攻击", kind = "special", mult = 1.0, pressure = 1, weight = 500, costShare = 0.3, duration = 5.8, impactSeconds = 1.769, pose = {asset="/HuaShira/Characters/Boss/YuCong/Anim/YuCong_Bing/YuCong_Bing_Skill_01.YuCong_Bing_Skill_01", start=1.489, impact=1.769, finish=2.029}, shieldImpact = "contact", hitWindows = {1.7694,1.9194,2.9394,3.0894} },
      { name = "技能-蓄力黑光", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 2.0, impactSeconds = 0.642, pose = {asset="/HuaShira/Characters/Boss/YuCong/Anim/YuCong_WuLi/YuCong_WuLi_Attack_01_B.YuCong_WuLi_Attack_01_B", start=0.362, impact=0.642, finish=0.902}, shieldImpact = "contact", hitWindows = {0.6418,0.7918} },
      { name = "右进洞", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 2.1, impactSeconds = 0.508, pose = {asset="/HuaShira/Characters/Boss/YuCong/Anim/YuCong_WuLi/YuCong_WuLi_Skill_05.YuCong_WuLi_Skill_05", start=0.228, impact=0.508, finish=0.768}, shieldImpact = "contact", hitWindows = {0.5085,0.7167} },
    },
  },
  ["YuDing_00"] = {
    name = "十二号.偃月刀偶“玉鼎”",
    actors = { "BP_Monster_FemaleVessel_YuDing_C", "BP_Monster_FemaleVessel_YuDing_LengTu_C" },
    capsules = {
      ["BP_Monster_FemaleVessel_YuDing_C"] = {radius=42, height=120},
      ["BP_Monster_FemaleVessel_YuDing_LengTu_C"] = {radius=42, height=120},
    },
    armorWear = {
      ["BP_Monster_FemaleVessel_YuDing_C"] = {contact=0.3},
      ["BP_Monster_FemaleVessel_YuDing_LengTu_C"] = {contact=0.3},
    },
    bloodResistances = {
      ["BP_Monster_FemaleVessel_YuDing_C"] = {small=1, burst=1, nonMeat=true},
      ["BP_Monster_FemaleVessel_YuDing_LengTu_C"] = {small=1, burst=1, nonMeat=true},
    },
    frostResistances = {
      ["BP_Monster_FemaleVessel_YuDing_C"] = {ice=0.3, duration=0.3},
      ["BP_Monster_FemaleVessel_YuDing_LengTu_C"] = {ice=0.3, duration=0.3},
    },
    lightningResistances = {
      ["BP_Monster_FemaleVessel_YuDing_C"] = {damage=-0.16},
      ["BP_Monster_FemaleVessel_YuDing_LengTu_C"] = {damage=-0.16},
    },
    poisonResistances = {
      ["BP_Monster_FemaleVessel_YuDing_C"] = {damage=1, buildup=1},
      ["BP_Monster_FemaleVessel_YuDing_LengTu_C"] = {damage=1, buildup=1},
    },
    codexIcons = {
      ["BP_Monster_FemaleVessel_YuDing_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_FemaleVessel_YuDing_w.T_BP_Monster_FemaleVessel_YuDing_w",
    },
    hpBase = 11000,
    variantHp = {
      ["BP_Monster_FemaleVessel_YuDing_LengTu_C"] = 4500.0,
    },
    qiBase = 2400.0,
    variantQi = {
      ["BP_Monster_FemaleVessel_YuDing_LengTu_C"] = 1200.0,
    },
    pressureBase = 100.0,
    variantPressure = {
      ["BP_Monster_FemaleVessel_YuDing_LengTu_C"] = 70.0,
    },
    attackBase = 100.0,
    variantAttack = {
      ["BP_Monster_FemaleVessel_YuDing_LengTu_C"] = 70.0,
    },
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/Boss/YuDing/SkinParts/YuDing_Body.YuDing_Body",
    idlePose = "/HuaShira/Characters/Boss/YuDing/Anim/YuDing_Battle_Idle.YuDing_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/Boss/YuDing/Weapon/YuDing_Weapon.YuDing_Weapon", parent="body", socket="weapon_r_Socket" },
      },
    },
    displayParts = {
      { name="CA_YuDing_Hair01", asset="/HuaShira/Characters/Boss/YuDing/SkinParts/CA_YuDing_Hair01.CA_YuDing_Hair01", parent="body", cloth=true },
      { name="CA_YuDing_Cloth01", asset="/HuaShira/Characters/Boss/YuDing/SkinParts/CA_YuDing_Cloth01.CA_YuDing_Cloth01", parent="body", cloth=true },
    },
    moves = {
      { name = "红眼远距离时停劈2", kind = "normal", mult = 1.2, pressure = 1.2, weight = 100, costShare = 0, duration = 4.17, impactSeconds = 1.814, pose = {asset="/HuaShira/Characters/Boss/YuDing/Anim/YuDing_Skill_02.YuDing_Skill_02", start=1.534, impact=1.814, finish=2.074}, shieldImpact = "contact", hitWindows = {1.8144,1.9386} },
      { name = "powerattack中距离时停劈", kind = "special", mult = 1.5, pressure = 1.5, weight = 100, costShare = 0.5, duration = 4.17, impactSeconds = 1.45, pose = {asset="/HuaShira/Characters/Boss/YuDing/Anim/YuDing_Skill_01.YuDing_Skill_01", start=1.170, impact=1.450, finish=1.710}, shieldImpact = "contact", hitWindows = {1.4503,1.5578} },
      { name = "特殊攻击-普攻二连2", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 3.93, impactSeconds = 0.888, pose = {asset="/HuaShira/Characters/Boss/YuDing/Anim/YuDing_Attack_02.YuDing_Attack_02", start=0.608, impact=0.888, finish=1.148}, shieldImpact = "contact", hitWindows = {0.8875,0.9931,2.0611,2.1667} },
      { name = "特殊攻击-普攻二连", kind = "special", mult = 0.8, pressure = 0.8, weight = 100, costShare = 0.3, duration = 3.63, impactSeconds = 0.805, pose = {asset="/HuaShira/Characters/Boss/YuDing/Anim/YuDing_Attack_01.YuDing_Attack_01", start=0.525, impact=0.805, finish=1.065}, shieldImpact = "contact", hitWindows = {0.8050,0.8884,1.8020,1.8984} },
    },
  },
  ["Zhuobi"] = {
    name = "守门人拙壁",
    actors = { "BP_Monster_Zhuobi_C" },
    capsules = {
      ["BP_Monster_Zhuobi_C"] = {radius=90, height=200},
    },
    armorWear = {
      ["BP_Monster_Zhuobi_C"] = {contact=3},
    },
    bloodResistances = {
      ["BP_Monster_Zhuobi_C"] = {small=1, burst=1},
    },
    frostResistances = {
      ["BP_Monster_Zhuobi_C"] = {ice=-0.16, duration=-0.16},
    },
    lightningResistances = {
      ["BP_Monster_Zhuobi_C"] = {damage=-0.3},
    },
    poisonResistances = {
      ["BP_Monster_Zhuobi_C"] = {damage=0.3, buildup=0.3},
    },
    codexIcons = {
      ["BP_Monster_Zhuobi_C"] = "/Game/PBZContent/UI/InGame/Literature/Gallery/T_BP_Monster_Zhuobi_w.T_BP_Monster_Zhuobi_w",
    },
    hpBase = 10000,
    qiBase = 4000.0,
    pressureBase = 130.0,
    attackBase = 130.0,
    inflictionBase = 1200.0,
    displayAsset = "/HuaShira/Characters/EliteMonster/JiangJun/SkinParts/ZhuoBi/ZhuoBi_Body.ZhuoBi_Body",
    idlePose = "/HuaShira/Characters/EliteMonster/JiangJun/ZhuoBi_Anim/ZhuoBi_Battle_Idle.ZhuoBi_Battle_Idle",
    weaponSets = {
      {
        { name="weapon_r_Socket", asset="/HuaShira/Characters/EliteMonster/JiangJun/Weapon/ZhuoBi_Weapon.ZhuoBi_Weapon", parent="body", socket="weapon_r_Socket" },
      },
    },
    displayParts = {
      { name="meshhead", asset="/HuaShira/Characters/EliteMonster/JiangJun/SkinParts/ZhuoBi/ZhuoBi_Head.ZhuoBi_Head", parent="body" },
      { name="CA_ZhuoBi_Cloth01", asset="/HuaShira/Characters/EliteMonster/JiangJun/SkinParts/ZhuoBi/CA_ZhuoBi_Cloth01.CA_ZhuoBi_Cloth01", parent="body", cloth=true },
      { name="CA_ZhuoBi_Hair01", asset="/HuaShira/Characters/EliteMonster/JiangJun/SkinParts/ZhuoBi/CA_ZhuoBi_Hair01.CA_ZhuoBi_Hair01", parent="body", cloth=true },
    },
    moves = {
      { name = "右回旋(打左侧", kind = "normal", mult = 1.0, pressure = 1, weight = 100, costShare = 0, duration = 3.43, impactSeconds = 1.069, pose = {asset="/HuaShira/Characters/EliteMonster/JiangJun/ZhuoBi_Anim/ZhuoBi_Skill_04.ZhuoBi_Skill_04", start=0.789, impact=1.069, finish=1.329}, shieldImpact = "contact", hitWindows = {1.0687,1.4375,3.1031,3.1364} },
      { name = "技能-后跳地波", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 3.73, impactSeconds = 1.419, pose = {asset="/HuaShira/Characters/EliteMonster/JiangJun/ZhuoBi_Anim/ZhuoBi_Skill_02.ZhuoBi_Skill_02", start=1.139, impact=1.419, finish=1.679}, shieldImpact = "contact", hitWindows = {1.4187,1.5644,3.1465,3.1798} },
      { name = "特殊攻击-单手右回旋+砸地", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.3, duration = 4.18, impactSeconds = 1.506, pose = {asset="/HuaShira/Characters/EliteMonster/JiangJun/ZhuoBi_Anim/ZhuoBi_SpecialAttack_03_A.ZhuoBi_SpecialAttack_03_A", start=1.226, impact=1.506, finish=1.766}, shieldImpact = "contact", hitWindows = {1.5061,1.7010,2.1882,2.2215} },
      { name = "大坐( 黑光", kind = "special", mult = 1.0, pressure = 1, weight = 100, costShare = 0.4, duration = 4.5, impactSeconds = 1.119, pose = {asset="/HuaShira/Characters/EliteMonster/JiangJun/ZhuoBi_Anim/ZhuoBi_SpecialAttack_03_B.ZhuoBi_SpecialAttack_03_B", start=0.839, impact=1.119, finish=1.379}, shieldImpact = "contact", hitWindows = {1.1188,1.2092,3.1042,3.1376} },
    },
  },
}

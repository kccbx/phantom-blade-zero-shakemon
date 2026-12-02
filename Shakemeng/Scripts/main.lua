local I18n=dofile(assert(debug.getinfo(1,"S").source:match("^@(.+[/\\])")).."i18n.lua")
local T=I18n.text
local UEHelpers = require("UEHelpers")
local scriptSource = debug.getinfo(1, "S").source
local scriptDir = assert(scriptSource:match("^@(.+[\\/])"), "Cannot resolve Shakemeng script directory")
local loadEncounter = assert(loadfile(scriptDir .. "encounter.lua"))
local Battle = dofile(scriptDir .. "battle.lua")
local Encounter = loadEncounter(Battle)
local encounter = Encounter.new()
local NativeAction=assert(loadfile(scriptDir.."native_action.lua"))(Encounter,Battle,dofile(scriptDir.."generated_support_attacks.lua"))
local duelNumber = 0
local DuelMenu = dofile(scriptDir .. "duel_menu.lua")
local DuelScene = dofile(scriptDir .. "duel_scene.lua")
local CameraFade = dofile(scriptDir .. "camera_fade.lua")
-- 真实招式表（tools/gen_moves.py 生成）。必须在此处加载：后面的 buildFromSpecies
-- 与 speciesFor 都要用，而 Lua 的 local 只对声明之后的代码可见。
local generatedMoves = dofile(scriptDir .. "generated_moves.lua")
-- 药品表（DT_MedicineTable）：17 种游戏原版恢复道具，名字与图标来自解包。
local generatedItems = dofile(scriptDir .. "generated_items.lua")
local Medicine = dofile(scriptDir .. "medicine.lua")
local Accessories = dofile(scriptDir .. "accessories.lua")
local DrinkEffects = dofile(scriptDir .. "drink_effects.lua")
local Roster = dofile(scriptDir .. "roster.lua")
Roster.registerBossForms(generatedMoves,"QiShu")
Roster.registerBossForms(generatedMoves,"056_YouLong")
Roster.registerBossForms(generatedMoves,"048_HookMan",{"BP_Monster_HookMan_HorseCartCombat_C"})
Roster.registerBossForms(generatedMoves,"054_ZuoShang",{"BP_Monster_ZuoShang_Ending_C"})
Roster.registerBossForms(generatedMoves,"YuCong",{"BP_Monster_YuCong_FirstTime_C","BP_Monster_YuCong_P1_C","BP_Monster_YuCong_Bing_C",
    "BP_Monster_YuCong_HunDun_C","BP_Monster_YuCong_WuLi_C"})
Roster.registerBossForms(generatedMoves,"LuanShi",{"BP_Monster_TieGui_C"})
Roster.registerBossForms(generatedMoves,"008_GreatBladeMan",{"BP_Monster_HuoDaoDuiZhang_C"})
Roster.registerBossForms(generatedMoves,"035_HuaShan",{"BP_Monster_HuaShan_RedTroop_BigBro_C","BP_Monster_HuaShan_JianOu_C"})
Roster.registerBossForms(generatedMoves,"016_MobManElite",{"BP_Monster_MobMan_Elite_C"})
Roster.registerBossForms(generatedMoves,"028_YanYan",{"BP_Monster_YanYan_Club_C"})
Roster.registerBossForms(generatedMoves,"057_WanJun",{"BP_Monster_WanJun_JinGua_C"})
Roster.registerBossForms(generatedMoves,"034_EMei",{"BP_Monster_EMei_Sword_Top_C"})
Roster.registerBossForms(generatedMoves,"058_MadDoctor",{"BP_Monster_Maddoctor_Elite_C"})
Roster.registerBossForms(generatedMoves,"YingMei",{"BP_Monster_YingMei_RedShadowBoneBlade_C"})
Roster.registerBossForms(generatedMoves,"015_PowerMan",{"BP_Monster_PowerMan_P2_C"})
Roster.registerBossForms(generatedMoves,"060_GuiChai_Yellow",{"BP_Monster_GuiChai_Yellow_MoDao_C","BP_Monster_GuiChai_Yellow_ShuangGou_C"})
Roster.registerBossForms(generatedMoves,"070_GuiChai_Cyan",{"BP_Monster_GuiChai_Cyan_ShuangYue_C"})
local BossRewards = dofile(scriptDir .. "boss_rewards.lua")
local RosterStore = dofile(scriptDir .. "roster_store.lua")
local NativeRoster = assert(loadfile(scriptDir .. "native_roster.lua"))(dofile(scriptDir .. "json.lua"))
local Notice = assert(loadfile(scriptDir .. "party_editor.lua"))(Roster, NativeRoster, DuelMenu)
-- Boss 选招用加权随机，需要打散默认种子，否则每次启动序列相同。
pcall(function() math.randomseed(os.time()) end)
local renderMenu
local selectAction

local function objectName(object)
    return object and object:IsValid() and object:GetFullName() or "unavailable"
end

local function read(operation)
    local ok, value = pcall(operation)
    if ok then
        return value
    end
end

-- 按蓝图类名反查物种：BP_Monster_LuanShi_C → LuanShi。
-- 必须定义在使用者之前（startDuel 会用到）。
local lookupActor = Roster.actorLookup(generatedMoves)
local function speciesFor(boss,catalogueClass)
    if catalogueClass then return lookupActor(catalogueClass) end
    local full = objectName(boss:GetClass())
    local short = full:match("([%w_]+_[Cc])%s*$")
    if not short then return nil, nil, full end
    return lookupActor(short)
end

local function attributeNumber(attributes, name)
    local value = read(function() return attributes:GetPropertyValue(name) end)
    if type(value) == "number" then return value end
    local current = read(function() return value.CurrentValue end)
    if type(current) == "number" then return current end
end

local function predictBossDamage(player, boss, amount, pressure,chaosPressure,frost,thunder,lightning,poison,paralysis)
    local world = player:GetWorld()
    if not world:IsValid() or boss:GetWorld():GetAddress() ~= world:GetAddress() then
        error("Boss and player are not in the same world")
    end

    local attack = attributeNumber(player:GetPropertyValue("AttributeSetBase"), "Attack")
    assert(attack and attack > 0 and attack < math.huge, "Invalid player Attack")
    local abilityLibrary = StaticFindObject("/Script/GameplayAbilities.Default__AbilitySystemBlueprintLibrary")
    local sourceAbility = abilityLibrary:GetAbilitySystemComponent(player)
    local targetAbility = abilityLibrary:GetAbilitySystemComponent(boss)
    assert(sourceAbility:IsValid() and targetAbility:IsValid(), "Ability system unavailable")

    local effect = LoadAsset("/PBZCombatAsset/Prototypes/GameplayEffects/Inflictions/GE_BleedBurst.GE_BleedBurst_C")
    local template = effect:GetCDO().GEComponents[1]
    assert(template:IsValid() and template:GetClass():GetFullName():find("PBZHitGameplayEffectComponent", 1, true),
        "Original hit component unavailable")
    local calculatorAsset = LoadAsset("/PBZCombatAsset/Config/DamageCalculator/DamageCalculator_PBZNormal.DamageCalculator_PBZNormal")
    local calculator = StaticConstructObject(calculatorAsset:GetClass(), boss, FName("None"),
        0, 0, false, false, calculatorAsset)
    assert(calculator:IsValid(), "Could not construct a private damage calculator")

    local attackTag = "Damage.Attack.Target.TrueDamage"
    local damageTag = "Damage.Damage.Target.TrueDamage"
    local chaosTag="Damage.Damage.Target.AngerDamage.Chaos"
    local frostAttack="Damage.Attack.Target.FrostAccumulation"
    local frostDamage="Damage.Damage.Target.FrostAccumulation"
    local paralysisAttack="Damage.Attack.Target.ElectrifiedAccumulation"
    local paralysisDamage="Damage.Damage.Target.ElectrifiedAccumulation"
    local poisonAttack="Damage.Attack.Target.PoisonAccumulation"
    local poisonDamage="Damage.Damage.Target.PoisonAccumulation"
    local thunderDamage="Damage.Damage.Target.ThunderAccumulation"
    local lightningAttack="Damage.Attack.Target.LightningDamage"
    local lightningDamage="Damage.Damage.Target.GeneralDamage.Lightning"
    lightning=math.min(amount,lightning or 0)
    local lightningRow
    local matched = false
    local matchedChaos=false
    local matchedParalysis=false
    local matchedPoison=false
    local matchedFrost=false
    local matchedThunder=false
    calculator.AttackDamageData:ForEach(function(_, property)
        local row = property:get()
        if row.AttackTag.TagName:ToString() == attackTag then
            assert(row.DamageTag.TagName:ToString() == damageTag
                and row.AttackAttribute.AttributeName:ToString() == "Attack"
                and not row.NormalizedAttackData, "Original true damage mapping changed")
            row.DamageMultiplier = 1 / attack
            matched = true
        elseif paralysis and paralysis>0 and row.AttackTag.TagName:ToString()==paralysisAttack then
            matchedParalysis=row.DamageTag.TagName:ToString()==paralysisDamage and row.AttackAttribute.AttributeName:ToString()=="Attack"
                and not row.NormalizedAttackData and row.DamageMultiplier==1
        elseif poison and poison>0 and row.AttackTag.TagName:ToString()==poisonAttack then
            matchedPoison=row.DamageTag.TagName:ToString()==poisonDamage and row.AttackAttribute.AttributeName:ToString()=="Attack"
                and not row.NormalizedAttackData and row.DamageMultiplier==1
        elseif frost and frost>0 and row.AttackTag.TagName:ToString()==frostAttack then
            matchedFrost=row.DamageTag.TagName:ToString()==frostDamage and row.AttackAttribute.AttributeName:ToString()=="Attack"
                and not row.NormalizedAttackData and row.DamageMultiplier==1
        elseif (lightning>0 or thunder and thunder>0) and row.AttackTag.TagName:ToString()==lightningAttack then
            assert(row.AttackAttribute.AttributeName:ToString()=="Attack" and not row.NormalizedAttackData)
            if row.DamageTag.TagName:ToString()==thunderDamage then
                -- Native buildup uses the partner's original attack attribute.
                -- The HP component uses the duel's separately scaled power.
                row.AttackTag.TagName=FName(thunderDamage)
                matchedThunder=true
            elseif row.DamageTag.TagName:ToString()==lightningDamage then
                lightningRow=row
            end
        elseif chaosPressure and chaosPressure>0 and row.AttackTag.TagName:ToString()=="Damage.Attack.Target.ChaosDamage"
            and row.DamageTag.TagName:ToString()==chaosTag then
            assert(row.AttackAttribute.AttributeName:ToString()=="Attack" and not row.NormalizedAttackData)
            -- The private calculator settles stance only. Feeding the original
            -- elemental input would also apply a second burn sourced by Soul.
            row.AttackTag.TagName=FName(chaosTag)
            row.DamageMultiplier=1/attack
            matchedChaos=true
        end
    end)
    assert(matched, "No original true damage mapping")

    local effectClass = StaticFindObject("/Script/GameplayAbilities.GameplayEffect")
    local hit = StaticConstructObject(template:GetClass(), effectClass:GetCDO(), FName("None"),
        0, 0, false, false, template)
    assert(hit:IsValid(), "Could not construct a private hit component")
    hit.CustomAttackData = nil
    hit.CustomCalculator = calculator
    hit.bApplyWeaponMultipliers = false
    hit.bApplyWeaponPower = false
    hit.AttackData:Empty()
    if amount>lightning or not (matchedFrost or matchedThunder or matchedPoison or matchedParalysis) and lightning==0 then
        hit.AttackData:Add({ TagName = FName(attackTag) }, amount-lightning)
    end
    if lightning>0 then
        assert(lightningRow and matchedThunder,"Original lightning damage mapping changed")
        hit.AttackData:Add({TagName=FName(lightningAttack)},lightning/attack)
    end
    if paralysis and paralysis>0 then
        assert(matchedParalysis,"Original paralysis accumulation mapping changed")
        hit.AttackData:Add({TagName=FName(paralysisAttack)},paralysis/attack)
    end
    if poison and poison>0 then
        assert(matchedPoison,"Original poison accumulation mapping changed")
        hit.AttackData:Add({TagName=FName(poisonAttack)},poison/attack)
    end
    if frost and frost>0 then
        assert(matchedFrost,"Original frost accumulation mapping changed")
        hit.AttackData:Add({TagName=FName(frostAttack)},frost / attack)
    end
    if thunder and thunder>0 then
        assert(matchedThunder,"Original lightning accumulation mapping changed")
        hit.AttackData:Add({TagName=FName(thunderDamage)},thunder/attack)
    end
    if chaosPressure and chaosPressure>0 then
        assert(matchedChaos,"Original chaos stance mapping unavailable")
        hit.AttackData:Add({TagName=FName(chaosTag)},chaosPressure)
    end
    local pressureTag = "Damage.Damage.Target.AngerDamage.Normal"
    if pressure and pressure > 0 then
        local sourcePressure = attributeNumber(player.AttributeSetBase, "ShachiAttack")
        if sourcePressure and sourcePressure > 0 then
            -- Use the partner's pressure in the original weapon-hit calculation.
            hit.AttackData:Add({TagName=FName("Damage.Attack.Target.AngerDamage")}, pressure / sourcePressure)
        end
    end

    -- UE4SS needs a native map here to retain GameplayTag keys.
    local nativeMap = player:GetClass():GetCDO().AttributeContainers
    local occupied = false
    nativeMap:ForEach(function() occupied = true end)
    assert(not occupied, "Prediction scratch map is busy")
    local prediction = {}
    local omitted=0
    local ok, failure = xpcall(function()
        local snapshot = {}
        local attributes = StaticFindObject("/Script/SGameAttributes.Default__AttributeUtils")
        attributes:CaptureCharacterAttributeSnapshot(player, snapshot)
        for key, value in pairs(snapshot.Snapshot) do
            nativeMap:Add(key:get(), value:get())
        end
        local function calculate()
            calculator:CalculateDamage(nativeMap,sourceAbility,targetAbility,hit.AttackSourceTags,
                hit.AttackData,hit.DamageCause,prediction)
        end
        calculate()
        if lightning>0 then
            local native=0
            for key,value in pairs(prediction.DamageData or {}) do
                if key:get().TagName:ToString()==lightningDamage then native=value:get();break end
            end
            assert(native>=0 and native<math.huge,"Invalid native lightning damage")
            if native==0 then
                omitted=lightning
            elseif math.abs(native-lightning)>.001 then
                -- Gear and resistance already contributed to the duel amount.
                -- Preserve the native damage event that rolls for a discharge.
                lightningRow.DamageMultiplier=lightningRow.DamageMultiplier*lightning/native
                prediction={}
                calculate()
            end
        end
    end, debug.traceback)
    nativeMap:Empty()
    if not ok then error(failure) end

    local predicted,predictedChaos = 0,0
    for key, property in pairs(prediction.DamageData or {}) do
        local tag, value = key:get().TagName:ToString(), property:get()
        if tag == damageTag or lightning>0 and tag==lightningDamage then
            predicted = predicted + value
        elseif pressure and pressure > 0 and tag == pressureTag then
            assert(value >= 0 and value < math.huge, "Invalid native stance damage")
        elseif matchedParalysis and tag==paralysisDamage then
            assert(value>=0 and value<math.huge,"Invalid native paralysis accumulation")
        elseif matchedPoison and tag==poisonDamage then
            assert(value>=0 and value<math.huge,"Invalid native poison accumulation")
        elseif matchedFrost and tag==frostDamage then
            assert(value>=0 and value<math.huge,"Invalid native frost accumulation")
        elseif matchedThunder and tag==thunderDamage then
            assert(value>=0 and value<math.huge,"Invalid native lightning accumulation")
        elseif matchedChaos and tag==chaosTag then
            predictedChaos=value
        else
            assert(math.abs(value) < 0.001, "Unexpected damage tag: " .. tag)
        end
    end
    if matchedChaos then assert(predictedChaos>=0 and predictedChaos<math.huge,"Invalid native chaos stance damage") end
    local matches = math.abs(predicted - (amount-omitted)) <= math.max(0.02, amount * 0.00001)
    print(("[Shakemeng] Damage prediction requested=%.3f predicted=%.3f match=%s"):format(
        amount, predicted, tostring(matches)))
    if matches then return sourceAbility, targetAbility, effectClass, hit, effect:GetCDO().GEComponents,omitted end
end


local activeSession
local queuedBoss, enteredBoss, phaseCarry
local phaseGuard
local pendingResume
local pendingReward
local worldReward
local checkStoryReward = true
local rewardBeforeHit, watchReward
local variantFor = Roster.executionVariants(generatedMoves)
local assetDir = scriptDir .. "../Assets/"
local assetJson = dofile(scriptDir .. "json.lua")
local sealModel = assert(loadfile(scriptDir .. "seal_model.lua"))(assetDir,assetJson)
local executionScene = assert(loadfile(scriptDir .. "execution_scene.lua"))(DuelScene,sealModel,assetJson,assetDir,
    Roster,generatedMoves,variantFor,dofile(scriptDir.."execution_reach.lua"),dofile(scriptDir.."execution_camera.lua"))
local Executions = assert(loadfile(scriptDir .. "execution_capture.lua"))(Roster,NativeRoster,
    generatedMoves,variantFor,UEHelpers,attributeNumber,function()
        return activeSession or pendingResume or Notice.isOpen()
    end,executionScene,BossRewards.usesCarriageCombat)
local steamChallenge=package.loadlib(scriptDir.."../Native/steam_confirm.dll","read_challenge")
local TrainerRewards = dofile(scriptDir .. "trainer_rewards.lua")
local steamConfirm,steamError=package.loadlib(scriptDir.."../Native/steam_confirm.dll","read_confirm")
DuelMenu.steamConfirm=steamConfirm
DuelMenu.steamBack=package.loadlib(scriptDir.."../Native/steam_confirm.dll","read_back")
DuelMenu.mouseDown=package.loadlib(scriptDir.."../Native/steam_confirm.dll","read_left_mouse")
DuelMenu.mouseBack=package.loadlib(scriptDir.."../Native/steam_confirm.dll","read_right_mouse")
if not steamConfirm then print("[Shakemeng] Steam equipment input unavailable: "..tostring(steamError)) end
local Equipment = assert(loadfile(scriptDir .. "equipment_party.lua"))(Roster, NativeRoster, generatedMoves, UEHelpers, steamConfirm)

local function worldSubsystem(player, classPath)
    return read(function()
        local class = StaticFindObject(classPath)
        local library = StaticFindObject("/Script/Engine.Default__SubsystemBlueprintLibrary")
        if class and class:IsValid() and library and library:IsValid() then
            return library:GetWorldSubsystem(player, class)
        end
    end)
end

local Trainers = assert(loadfile(scriptDir .. "trainers.lua"))(UEHelpers, DuelMenu, generatedMoves,
    variantFor, steamChallenge, worldSubsystem, TrainerRewards.identity)

local function originalEncounter(boss, duel)
    if not boss or not boss:IsValid() then return end
    local world = boss:GetWorld()
    local classPath = objectName(boss:GetClass()):match("^%S+ (.+)$")
    local def, stage = BossRewards.identify(objectName(world),classPath,
        boss:K2_GetActorLocation(), function(tag)
            local events=worldSubsystem(boss,"/Script/ProjectPBZ.EventPipelineManager")
            if events and events:IsValid() then return events:HasTagWithOutSource({TagName=FName(tag)}) end
        end)
    if def then return def, stage end
    if duel then
        return BossRewards.executionAfterPursuit(duel, world:GetAddress(), boss:GetAddress(), objectName(boss), classPath)
    end
end

local function actorSpot(actor)
    local p, r = actor:K2_GetActorLocation(), actor:K2_GetActorRotation()
    return {position={X=p.X,Y=p.Y,Z=p.Z}, rotation={Pitch=r.Pitch,Yaw=r.Yaw,Roll=r.Roll}}
end

local function playBossExecution(player, boss, execution, spots)
    if not player:IsValid() or player:GetWorld():GetAddress() ~= boss:GetWorld():GetAddress()
        or (attributeNumber(player:GetPropertyValue("AttributeSetBase"), "Health") or 0) <= 0 then
        return false, "original executor unavailable"
    end
    local component = player:GetComponentByClass(StaticFindObject("/Script/SGameExecution.ExecutionComponent"))
    if not component or not component:IsValid() then return false, "missing execution component" end
    local function ability(name)
        return LoadAsset(execution.root .. name .. "." .. name .. "_C")
    end
    local from, to = ability(execution.executor), ability(execution.target)
    if not from or not from:IsValid() or not to or not to:IsValid() then
        return false, "original execution abilities unavailable"
    end
    if spots then
        -- A long pursuit can leave the area where the original finisher awards its weapon.
        local previous = actorSpot(boss)
        if not boss:K2_TeleportTo(spots.boss.position,spots.boss.rotation) then
            return false, "original execution site occupied"
        end
        if not player:K2_TeleportTo(spots.player.position,spots.player.rotation) then
            boss:K2_TeleportTo(previous.position,previous.rotation)
            return false, "original executor site occupied"
        end
    end
    -- The native counter uses this pair on the player's component. The final
    -- strike, death sequence, kill record and weapon grant occur in game time.
    component:PlayExactExecution({ExecutionAbility=from, ExecutedAbility=to}, boss, 0)
    print("[Shakemeng] Original paired execution started for " .. objectName(boss))
    return true
end

local function hitBossActor(player,boss,roundDamage,pressure,duel,chaosPressure,frost,thunder,lightning,poison,paralysis)
    local targetAttributes = boss:GetPropertyValue("AttributeSetBase")
    local before = attributeNumber(targetAttributes, "Health")
    if not before or before <= 0 then return nil, "Boss is already defeated" end
    local def
    if not roundDamage then
        local _, outside
        def, _, outside = originalEncounter(boss,duel)
        if def and def.execution then
            return playBossExecution(player,boss,def.execution,outside and duel.executionSpots)
        end
    end

    local classPath = objectName(boss:GetClass()):match("^%S+ (.+)$")
    local amount = roundDamage or BossRewards.finishingHitAmount(classPath, before)
    local sourceAbility,targetAbility,effectClass,hit,layout,omitted=predictBossDamage(player,boss,amount,pressure,chaosPressure,frost,thunder,lightning,poison,paralysis)
    if not sourceAbility then return nil, "damage prediction mismatch" end
    local effect = effectClass:GetCDO()
    local occupied = false
    effect.GEComponents:ForEach(function() occupied = true end)
    assert(effect.DurationPolicy == 0 and not occupied, "Native GameplayEffect slot is busy")

    local releasedLock
    local ok, failure = xpcall(function()
        effect.GEComponents = layout
        local components = effect.GEComponents
        for index = 1, components:GetArrayNum() do
            components[index] = nil
        end
        components[1] = hit
        -- Release only the observed floor for this arena and form. A failed
        -- hit restores it on the same living actor below.
        local lockPath = not roundDamage and def and classPath==def.final and def.finalHealthLock
        if lockPath then
            local lock=LoadAsset(lockPath)
            assert(lock and lock:IsValid(),"original boss health lock unavailable")
            local count=targetAbility:GetGameplayEffectCount(lock,targetAbility,false)
            if count>0 then
                assert(count==1,"unexpected boss health lock stack")
                targetAbility:RemoveActiveGameplayEffectBySourceEffect(lock,targetAbility,-1)
                releasedLock=lock
                assert(targetAbility:GetGameplayEffectCount(lock,targetAbility,false)==0,"boss health lock is still active")
            end
        end
        sourceAbility:BP_ApplyGameplayEffectToTarget(effectClass, targetAbility, 1, {})
    end, debug.traceback)
    effect.GEComponents:Empty()
    local actorPresent = boss:IsValid()
    local targetValid = actorPresent and targetAttributes:IsValid()
    local after = targetValid and attributeNumber(targetAttributes, "Health")
    local lethal = after and after <= 0
    if releasedLock and targetValid and not lethal and targetAbility:IsValid()
        and targetAbility:GetGameplayEffectCount(releasedLock,targetAbility,false)==0 then
        targetAbility:BP_ApplyGameplayEffectToTarget(releasedLock,targetAbility,1,{})
    end
    if not ok then error(failure) end
    print(("[Shakemeng] Boss %s hit requested=%.3f before=%.3f after=%s lethal=%s targetValid=%s"):format(
        roundDamage and "round" or "finishing", amount, before, tostring(after), tostring(lethal == true), tostring(targetValid)))
    -- A native death can remove the actor during the hit. The reward observer
    -- still requires the original kill record and weapon before capture.
    return lethal == true or not actorPresent,after,omitted
end

local function defeatBoss(player,boss,roundDamage,pool,pressure,duel,chaosPressure,frost,thunder,lightning,poison,paralysis)
    if not pool then return hitBossActor(player,boss,roundDamage,pressure,duel,chaosPressure,frost,thunder,lightning,poison,paralysis) end
    local affectAnchor
    if frost and frost>0 or thunder and thunder>0 or lightning and lightning>0 or poison and poison>0 or paralysis and paralysis>0 then
        affectAnchor=function(anchor)
            local dead,detail,omitted=hitBossActor(player,anchor,lightning or 0,nil,nil,nil,frost,thunder,lightning,poison,paralysis)
            if dead==nil then print("[Shakemeng] Shared boss status hit unavailable: "..tostring(detail)) end
            return omitted
        end
    end
    return Encounter.hitPool(pool,boss,player:GetWorld(),roundDamage,affectAnchor)
end

local function originalGroupActors(members,world)
    local expected, actors={},{}
    for _,member in ipairs(members) do expected[member.spawner]=true end
    for _,spawner in ipairs(FindAllOf("BP_AISpawner_C") or {}) do
        if spawner:IsValid() then
            local name=spawner:GetFName():ToString()
            if expected[name] then
                local actor=spawner:GetPawn()
                if actor and actor:IsValid() and actor:GetWorld():GetAddress()==world:GetAddress() then
                    actors[name]=actor:GetAddress()
                end
            end
        end
    end
    return actors
end

local function actorTarget(boss,pool)
    local attributes=read(function() return boss:GetPropertyValue("AttributeSetBase") end)
    local hp=pool and pool:GetPoolHealth() or attributeNumber(attributes,"Health")
    local maximum=pool and pool:GetPoolMaxHealth() or attributeNumber(attributes,"Health_Max")
    if not (hp and hp>0 and maximum and maximum>0 and maximum<math.huge) then return end
    return {boss=boss,pool=pool,hp=hp,maxHealth=maximum,pressure=attributeNumber(attributes,"ShachiAttack"),
        nativeAttack=attributeNumber(attributes,"Attack"),inflictionMax=attributeNumber(attributes,"Infliction_Max"),
        lightningResistance=attributeNumber(attributes,"Resistance_Lightning"),
        bloodResistances={small=attributeNumber(attributes,"Resistance_BleedAccumulation"),
            burst=attributeNumber(attributes,"Resistance_BloodBurstAccumulation"),damage=attributeNumber(attributes,"Resistance_Blood"),
            nonMeat=read(function() return boss.AbilitySystemComponent:HasMatchingGameplayTag({TagName=FName("CharacterType.Humanoid.NonMeat")}) end)},
        killingIntent=attributeNumber(attributes,"Shachi"),maxKillingIntent=attributeNumber(attributes,"Shachi_Max")}
end

local function findBattleTarget(world,group,memberTurns,guards,preferred)
    if guards then
        local chosen
        local living={}
        for address,record in pairs(guards) do
            local pawn=record.pawn
            if pawn:IsValid() and not pawn.bHidden and pawn:GetWorld():GetAddress()==world:GetAddress()
                and objectName(pawn)==record.name then
                local nextTarget=actorTarget(pawn)
                if nextTarget then
                    living[address]=pawn
                    if not chosen or address==preferred or chosen.boss:GetAddress()~=preferred and address<chosen.boss:GetAddress() then
                        chosen=nextTarget
                    end
                end
            end
        end
        if chosen then
            chosen.registered=living
            local _,entry,class=speciesFor(chosen.boss)
            chosen.name=Encounter.displayName(class,entry)
        end
        return chosen,"no surviving original guard"
    end
    local candidates = {}
    for _, widget in ipairs(FindAllOf("UserWidget") or {}) do
        if widget:IsValid() and widget:GetFullName():match("^WB_BossHPBar_C ")
            and read(function() return widget:IsVisible() end) == true then
            local boss = read(function() return widget:GetPropertyValue("Character") end)
            local pool
            if boss and boss:IsValid() and boss:GetClass():GetFName():ToString()=="PBZSharedHealthPool" then
                pool=boss
                boss=Encounter.poolAnchor(pool,world)
            end
            if boss and boss:IsValid() and boss:GetWorld():GetAddress() == world:GetAddress() then
                if BossRewards.usesCarriageCombat(objectName(world), boss:GetClass():GetFName():ToString()) then
                    return nil, "original carriage combat"
                end
                local target=actorTarget(boss,pool)
                if target then
                    target.name=read(function()
                        local label = widget:GetPropertyValue("BossName"):GetText()
                        local text = type(label) == "string" and label or label:ToString()
                        if text ~= "" then return text end
                    end)
                    if group then target.instance,target.class=objectName(boss),boss:GetClass():GetFName():ToString() end
                    candidates[boss:GetAddress()]=target
                end
            end
        end
    end
    if group then
        local target=Encounter.groupTarget(group,candidates,function(members) return originalGroupActors(members,world) end)
        if target then
            target.registered={}
            for address,entry in pairs(candidates) do target.registered[address]=entry.boss end
        end
        return target,"waiting for original boss group"
    end
    local address, candidate = next(candidates)
    if not address then return nil, "no living Boss target" end
    local worldName=objectName(world)
    local dream=Encounter.summonTarget(candidates,function(actor) return BossRewards.dreamSummoner(worldName,actor) end)
    if dream then
        if dream.summoner:GetAddress()==dream.boss:GetAddress() then
            local puppet
            BossRewards.eachDreamDoll(dream.summoner,function(pawn)
                local target=actorTarget(pawn)
                if target and (not puppet or pawn:GetAddress()<puppet.boss:GetAddress()) then
                    target.summoner=dream.summoner
                    target.catalogueClass=pawn:GetClass():GetSuperStruct():GetFName():ToString()
                    target.name=generatedMoves.FemaleDoll.codexNames[target.catalogueClass]
                    puppet=target
                end
            end)
            if puppet then return puppet end
        end
        return dream
    end
    if next(candidates, address) then
        local resolver=StaticFindObject("/Script/SGameAI.Default__MobGroup")
        if resolver and resolver:IsValid() then
            local wanted=activeSession and activeSession.bossAddress or queuedBoss and queuedBoss.address
            local target=Encounter.multiTarget(candidates,wanted,function(pawn) return resolver:ResolveMobGroupForActor(pawn) end)
            if target then return target end
        end
        return nil, "multiple living Boss targets"
    end
    local definition=originalEncounter(candidate.boss)
    if definition and definition.groupMembers then
        local player=UEHelpers.GetPlayer()
        local ok,members=pcall(BossRewards.companions,definition,candidate.boss)
        if ok and player and player:IsValid() then
            local chosen,chosenTurn
            for _,member in ipairs(members) do
                local id=member:GetAddress()
                if id~=address and not member.bHidden
                    and read(function() return member:GetController():BlueprintGetTeamAttitudeTowards(player) end)==2 then
                    local add=actorTarget(member)
                    if add then
                        -- A guard can return with full health. Let the others
                        -- take their turns before selecting that instance again.
                        local previous=memberTurns and memberTurns[id]
                        local turn=previous and previous.name==objectName(member) and previous.round or 0
                        if not chosen or turn<chosenTurn or turn==chosenTurn and id<chosen.boss:GetAddress() then
                            chosen,chosenTurn=add,turn
                        end
                    end
                end
            end
            if chosen then
                chosen.groupLeader=candidate.boss
                chosen.registered={[address]=candidate.boss}
                local _,species,class=speciesFor(chosen.boss)
                chosen.name=Encounter.displayName(class,species)
                return chosen
            end
        end
    end
    return candidate
end

local function rememberGuards(session)
    if not session.def or not session.def.groupMembers or not session.boss:IsValid() then return end
    local ok,members=pcall(BossRewards.companions,session.def,session.boss)
    if not ok then return end
    local guards={}
    local player=UEHelpers.GetPlayer()
    for _,pawn in ipairs(members) do
        if pawn:GetAddress()~=session.bossAddress and not pawn.bHidden and
            read(function() return pawn:GetController():BlueprintGetTeamAttitudeTowards(player) end)==2 then
            guards[pawn:GetAddress()]={pawn=pawn,name=objectName(pawn)}
        end
    end
    if next(guards) then return guards end
end

local function sameBoss(record, boss)
    return record and boss and boss:IsValid() and record.address == boss:GetAddress()
        and record.world == boss:GetWorld():GetAddress() and record.name == objectName(boss)
end

local function bossRecord(boss)
    return {world=boss:GetWorld():GetAddress(), address=boss:GetAddress(), name=objectName(boss)}
end

-- The skip prompt can appear before movement is disabled. Leave the native
-- input mapping and camera alone for the whole sequence, including held E.
local function skipPromptVisible(world)
    for _,widget in ipairs(FindAllOf("BP_SequenceSkipButton_Hold_C") or {}) do
        if widget:IsValid() and widget:GetWorld():GetAddress()==world:GetAddress() and widget:IsVisible() then
            local tree = widget
            while tree and tree:IsValid() and tree:IsVisible() do tree=tree:GetParent() end
            if not tree or not tree:IsValid() then return true end
        end
    end
    return false
end

local function nativeCinematic(world, pc)
    return pc:IsMoveInputIgnored() or read(function() return pc.bCinematicMode end)==true or skipPromptVisible(world)
end

local function nativeBossMenuOpen(world)
    for _,kind in ipairs({"W_pickupgear_C","W_PickupItemUI_C","W_PickupLetter_C","WB_Hud_tutorial_Complex_C","W_CompleteUI_BadEnding_C"}) do
        for _,page in ipairs(FindAllOf(kind) or {}) do
            if page:IsValid() and page:GetWorld():GetAddress()==world:GetAddress()
                and read(function() return page:IsActivated() end)==true then return true end
        end
    end
    return false
end

local function playingPhaseMontage(boss,def)
    if not def or not def.phaseMontages or not boss or not boss:IsValid() then return false end
    return read(function()
        local anim=boss.Mesh:GetAnimInstance()
        local montage=anim and anim:IsValid() and anim:GetCurrentActiveMontage()
        return montage and montage:IsValid() and def.phaseMontages[montage:GetFName():ToString()]
    end)==true
end

local function releasePhaseGuard()
    local guard=phaseGuard
    if not guard then return end
    if guard.ability:IsValid() then
        local ok,err=pcall(function() guard.ability:RemoveActiveGameplayEffect(guard.handle,-1) end)
        if not ok then
            if not guard.retry then print("[Shakemeng] Trainer phase protection cleanup failed: "..tostring(err)) end
            guard.retry=true
            return
        end
    end
    phaseGuard=nil
    print("[Shakemeng] Trainer phase protection released")
end

local function protectTrainerDuringFinisher(session,player)
    -- Lei Dang fires during his native finishing animation, with the input
    -- already back in the story. Keep a handle to our own dodge effect.
    local lockedFinisher=session.nativeStage=="first" and session.hitFloor and session.def.firstHealthLock
    local lock
    local lockPath=session.def and (session.finishStrike and session.def.finishLock or session.def.phaseGuardLock)
    if session.hitFloor and lockPath then
        local original=LoadAsset(lockPath)
        if original and original:IsValid() and session.boss.AbilitySystemComponent:GetGameplayEffectCount(original,nil,false)>0 then lock=original end
    end
    if not lockedFinisher and not session.finishStrike and not session.group and not session.remainingBars
        and not session.summoner and not session.interludeHost and not lock then return end
    local ability=player.AbilitySystemComponent
    local effectPath=session.finishStrike and "/Game/PBZContent/Blueprint/FlowGraph/GamePlayEffect/GE_FlowInvulnerable.GE_FlowInvulnerable_C"
        or "/PBZCombatAsset/Prototypes/GameplayEffects/GE_DodgeInvulnerable.GE_DodgeInvulnerable_C"
    local effect=LoadAsset(effectPath)
    assert(ability:IsValid() and effect and effect:IsValid(),"original trainer protection unavailable")
    if session.finishStrike and ability:GetGameplayEffectCount(effect,nil,false)>0 then return end
    local guard={ability=ability,world=session.world,
        expires=session.gameplay:GetTimeSeconds(session.world)+12,gameplay=session.gameplay}
    if lock then
        -- The story grab explicitly ignores dodge invulnerability. Let that
        -- animation run while ordinary attacks cannot kill the trainer.
        guard.lock,guard.boss=lock,session.boss
    end
    guard.handle=ability:BP_ApplyGameplayEffectToTarget(effect,ability,1,{})
    phaseGuard=guard
    print("[Shakemeng] Trainer phase protection started")
end

local function closeDuel(reason,nativeDeath)
    local session = activeSession
    if not session then return end
    NativeAction.stop(session)
    if session.scene then session.scene:destroy(); session.scene = nil end
    local resumed = not session.world:IsValid() or read(function()
        session.gameplay:SetGamePaused(session.world, false)
        return session.gameplay:IsGamePaused(session.world) == false
    end)
    if not resumed and reason ~= "world_change" then
        if not pendingResume then
            pendingResume = {session=session,reason=reason,nativeDeath=nativeDeath}
            print("[Shakemeng] Duel cleanup waiting for the world to resume")
        end
        session.busy = true
        return
    end
    activeSession, pendingResume = nil, nil
    if session.hud then session.hud:destroy() end
    if reason=="phase" then
        encounter:finish("phase")
        if session.hitFloor and sameBoss(session.summoner,session.boss) then
            session.summoner.floor=session.hitFloor
        end
        -- Only the game can produce the next opponent. Retain Lua battle
        -- state without holding the departed character, HUD or camera alive.
        phaseCarry = {battle=session.battle,id=session.id,def=session.def,source=enteredBoss,
            floor=session.hitFloor,world=session.worldId,playerAddress=session.playerAddress,
            sameAfterCinematic=session.sameAfterCinematic,
            group=session.group,summoner=session.summoner,guards=session.guards,
            remainingBars=session.remainingBars,memberTurns=session.memberTurns,
            defeatedMember=nativeDeath and session.memberTurns~=nil,
            interludeHost=session.interludeHost,
            awaitingReplacement=session.nativeStage=="first" and session.def and session.def.first~=session.def.final}
        session.battle.nativeHit=nil
        local player
        if session.phaseDamage or session.finishStrike or session.remainingBars then
            player=UEHelpers.GetPlayer()
            if not player or not player:IsValid() or player:GetAddress()~=session.playerAddress
                or player:GetWorld():GetAddress()~=session.worldId then phaseCarry=nil; return end
            if (session.phaseDamage or session.finishStrike) and not sameBoss(enteredBoss,session.boss) then
                phaseCarry=nil; return
            end
            local protected,problem=pcall(protectTrainerDuringFinisher,session,player)
            if not protected then print("[Shakemeng] Trainer phase protection unavailable: "..tostring(problem)) end
        end
        if session.phaseDamage or session.finishStrike then
            if session.finishStrike then
                phaseCarry.finishStrike=session.finishStrike
                print("[Shakemeng] Waiting for original serpent finisher window")
                return
            end
            print(("[Shakemeng] Native phase handoff id=%s instance=%s trigger=%s"):format(
                session.id,session.boss:GetFName():ToString(),session.hitFloor and "health" or "death"))
            local receipt
            -- The lake queen's native kill is recorded after the group's final QTE.
            -- Keep the pre-hit count so only the eventual story reward can recruit her.
            if session.group and session.nativeStage=="final" then
                receipt=rewardBeforeHit(session,player)
                pendingReward=receipt
            end
            local ok,dead,hp=pcall(defeatBoss,player,session.boss,session.phaseDamage,session.pool)
            if not ok or not dead and (not session.hitFloor or type(hp)~="number" or hp>session.hitFloor+.02) then
                phaseCarry=nil
                if receipt then pendingReward=nil end
                print("[Shakemeng] Original phase hit unconfirmed: "..tostring(ok and hp or dead))
                return
            end
            if dead and session.memberTurns then phaseCarry.defeatedMember=true end
            if dead and type(hp)=="number" and hp<=0 and not session.hitFloor then
                phaseCarry.refilledMedicine=session.battle:refillAfterKill()
            end
            if receipt then watchReward(receipt) end
            if session.group and session.group.actors and dead then session.group.index=session.group.index+1 end
        end
        if phaseCarry.defeatedMember then
            phaseCarry.memberTurns[session.bossAddress]={name=session.bossId,round=session.battle.round}
        end
        print(("[Shakemeng] Waiting for original phase after duel %s instance=%s"):format(session.id,session.bossId))
        return
    end
    local context
    local player = reason == "completed" and session.battle.winner == "player" and UEHelpers.GetPlayer()
    if player and player:IsValid() and session.world:IsValid()
        and player:GetAddress() == session.playerAddress
        and player:GetWorld():GetAddress() == session.worldId then
        if session.trainer then
            if session.trainer:IsValid() and objectName(session.trainer) == session.trainerId
                and session.trainer:GetWorld():GetAddress() == session.worldId then
                context = {trainerId=session.trainerId, worldId=session.worldId}
            end
        else
            local candidate = findBattleTarget(session.world,session.group,nil,session.guards,session.bossAddress)
            local original=Encounter.settlementTarget(candidate,session.bossAddress,session.bossId,session.poolAddress)
            if original then
                context = { bossId = session.bossId, worldId = session.worldId, inBossBattle = true }
                session.boss=original
            end
        end
    end
    local result, failure = encounter:finish(reason, context)
    if not result then
        encounter:finish("interrupted")
        error(failure)
    end
    print(("[Shakemeng] Duel closed id=%d reason=%s winner=%s resumed=%s defeatBoss=%s"):format(
        session.id, reason, tostring(session.battle.winner), tostring(resumed == true), tostring(result.defeatBoss)))
    if result.npcWon then
        local gear=session.battle.player.monster.gear or {}
        local ok, paid, detail = pcall(TrainerRewards.pay, NativeRoster, player,
            session.trainerRewardKey,session.trainerChapter,gear.dustBonus)
        print(("[Shakemeng] NPC first-win dust key=%s paid=%s result=%s"):format(
            tostring(session.trainerRewardKey), tostring(ok and paid), tostring(ok and detail or paid)))
    end
    if result.defeatBoss then
        local receipt = rewardBeforeHit(session, player)
        if receipt then pendingReward=receipt end
        local guards=rememberGuards(session)
        local ok, applied, why = pcall(defeatBoss, player, session.boss, nil, session.pool, nil, session)
        if ok and not applied and why == 1 and receipt and receipt.phase == "final" and receipt.def.retryAtOneHp then
            receipt.oneHpTarget = {name=session.bossId,address=session.bossAddress}
            print("[Shakemeng] Original boss held at one HP; waiting for the next native reward check")
            watchReward(receipt)
        elseif ok and not applied and type(why)=="number" and session.def and session.def.restoresHealthOnDefeat then
            print("[Shakemeng] Finishing hit returned control to the original rainy prologue scene")
        elseif not ok or not applied then
            if pendingReward==receipt then pendingReward=nil end
            print("[Shakemeng] Duel settlement incomplete: " .. tostring(not ok and applied or why or "Boss defeat not confirmed by HP"))
        else
            if receipt then pendingReward=receipt;watchReward(receipt) end
            local nextGuard=guards and findBattleTarget(session.world,nil,nil,guards)
            if nextGuard then
                session.remainingBars=Encounter.remainingBars(session.bossAddress,session.worldId,nextGuard.registered)
                phaseCarry={battle=session.battle,id=session.id,source=enteredBoss,guards=guards,
                    world=session.worldId,playerAddress=session.playerAddress}
                session.battle.nativeHit=nil
                local protected,problem=pcall(protectTrainerDuringFinisher,session,player)
                if not protected then print("[Shakemeng] Trainer phase protection unavailable: "..tostring(problem)) end
            end
        end
    end
end

local function inspectMonsterData(target)
    local attributes = target:GetPropertyValue("AttributeSetBase")
    local class = attributes:GetClass()
    for _ = 1, 6 do
        if not class or not class:IsValid() then break end
        class:ForEachProperty(function(property)
            local name = property:GetFName():ToString()
            local value = attributeNumber(attributes, name)
            if value then
                print(("[Shakemeng] Native stat %s=%.3f"):format(name, value))
            end
        end)
        class = class:GetSuperStruct()
    end
    local reported = {}
    for _, actor in ipairs(FindAllOf("Character") or {}) do
        if actor:IsValid() and objectName(actor):find("BP_Monster", 1, true) then
            local className = objectName(actor:GetClass())
            if not reported[className] then
                reported[className] = true
                local mesh = read(function() return actor.Mesh:GetSkeletalMesh_DEPRECATED() end)
                print("[Shakemeng] Native monster class=" .. className .. " mesh=" .. objectName(mesh))
            end
        end
    end
end


local rosterPath = scriptDir .. "roster.dat"

-- Opt-in import into the currently played save, never into every old slot.
local function importLegacyRoster()
    if activeSession or pendingReward or Notice.isOpen() then return end
    local player = UEHelpers.GetPlayer()
    if not player or not player:IsValid() then return end
    local save, err = RosterStore.load(rosterPath)
    local ok, status
    if save then ok, status = NativeRoster.update(Roster.importLegacy, save) end
    print("[Shakemeng] Legacy roster import: " .. tostring(status or err))
    local messages = {
        saved = "已将旧名册导入当前进度，请在铃铛保存。",
        current_roster_not_empty = "当前存档已有伙伴。",
        legacy_roster_empty = "找不到可导入的旧伙伴。",
    }
    local library = StaticFindObject("/Script/Engine.Default__KismetSystemLibrary")
    pcall(function()
        library:PrintString(player, T(messages[status] or "名册导入失败，请查看日志。"),
            true, false, {R=1,G=1,B=1,A=1}, 5, FName("ShakemengRoster"))
    end)
end

local function backpackFor(player)
    return worldSubsystem(player, "/Script/ProjectPBZ.PBZBackPackSubsystem")
end

local function liveStoryReward(def)
    local player = UEHelpers.GetPlayer()
    if not player or not player:IsValid() then return false end
    if def.liveWeaponGroup then
        local group = StaticFindObject(def.liveWeaponGroup)
        if not group or not group:IsValid() or group:GetOuter():GetWorld():GetAddress() ~= player:GetWorld():GetAddress()
            or group:HasAliveMembers() or group:HasClearBlockers() then return false end
        local pack = backpackFor(player)
        return pack and pack:IsValid() and BossRewards.hasFinalWeapon(pack, def)
    end
    local events = worldSubsystem(player, "/Script/ProjectPBZ.EventPipelineManager")
    if not events or not events:IsValid() or not events:HasTagWithOutSource({TagName=FName(def.clearedTag)}) then return false end
    if def.itemlessEndingTag and events:HasTagWithOutSource({TagName=FName(def.itemlessEndingTag)}) then return true end
    if def.accessory and not NativeRoster.hasAccessory(def.accessory) then return false end
    if not def.item and not def.weapon then return true end
    local pack = backpackFor(player)
    if not pack or not pack:IsValid() then return false end
    return (not def.weapon or BossRewards.hasFinalWeapon(pack, def))
        and (not def.item or pack:HasEnoughItem(FName(def.item), 1, {})
            or (def.combinedItem ~= nil and pack:HasEnoughItem(FName(def.combinedItem), 1, {})))
end

local function ownsReward(pack, def)
    if def.itemlessEndingTag then return liveStoryReward(def) end
    if def.defeatedSpawner then return NativeRoster.hasGroupReward(def) end
    if def.accessory then return NativeRoster.hasAccessory(def.accessory) end
    if def.item then return NativeRoster.hasInventoryItem(def.item, def.combinedItem) end
    if not def.weapon then return NativeRoster.hasGlobalTag(def.clearedTag) end
    return BossRewards.hasFinalWeapon(pack, def)
end

local function rewardReceipt(boss, player, id, name, beforeDeath, duel)
    local def, phase = originalEncounter(boss,duel)
    if phase ~= "final" or not BossRewards.canRecruit(def) or not player or not player:IsValid() then return end
    local world = player:GetWorld()
    if boss:GetWorld():GetAddress() ~= world:GetAddress() then return end
    local pack = backpackFor(player)
    if not pack or not pack:IsValid() then return end
    local owned = read(function() return ownsReward(pack, def) end)
    if owned == nil then return end
    local previous = beforeDeath and NativeRoster.bossKills(def.key, def.final) or nil
    if owned and previous == nil then return end
    print(("[Shakemeng] Watching original reward %s source=%s phase=%s previousKills=%s"):format(
        def.key,id,phase,tostring(previous)))
    return {id=id, worldId=world:GetAddress(), bossId=objectName(boss), bossAddress=boss:GetAddress(),
        playerAddress=player:GetAddress(), packAddress=pack:GetAddress(),
        def=def, phase=phase, rewardAlreadyOwned=owned, name=name,
        previousKills=previous, checks=0}
end
rewardBeforeHit = function(session, player)
    return rewardReceipt(session.boss, player, session.id, session.bossName, true, session)
end

local function rememberFinalCheckpoint(receipt)
    if BossRewards.hasStoryCheckpoint(receipt.def) and type(receipt.previousKills) == "number" then
        local saved, err = NativeRoster.update(BossRewards.rememberStoryFight, receipt.def, receipt.previousKills)
        if saved or err == nil then
            receipt.storyCheckpoint = true
            checkStoryReward = true
            return true
        end
        print("[Shakemeng] Could not record story checkpoint: " .. tostring(err))
    end
end

watchReward = function(receipt)
    if pendingReward ~= receipt then return end
    if receipt.checks == 0 and receipt.phase == "final" and rememberFinalCheckpoint(receipt) then return end
    local player = UEHelpers.GetPlayer()
    local samePlayer = read(function()
        return player:IsValid() and player:GetAddress() == receipt.playerAddress
            and player:GetWorld():GetAddress() == receipt.worldId
    end)
    local pack = samePlayer and backpackFor(player)
    local owned = read(function()
        if pack and pack:IsValid() and pack:GetAddress() == receipt.packAddress then
            return ownsReward(pack, receipt.def)
        end
    end)
    if owned == true and receipt.phase == "final" then
        local def = receipt.def
        -- An already-owned blade says nothing about whether today's group cleared.
        local requiredTag = (BossRewards.hasStoryCheckpoint(def) or receipt.rewardAlreadyOwned) and def.clearedTag
        local kills = NativeRoster.bossKills(def.key, def.final, requiredTag)
        if BossRewards.confirmed(receipt.rewardAlreadyOwned, receipt.previousKills, owned, kills) then
            local ok, status = NativeRoster.update(BossRewards.recruit, def, receipt.name, Roster, generatedMoves)
            if ok or status == "already_captured" then
                pendingReward = nil
                print(("[Shakemeng] Final reward confirmed id=%s reward=%s kills=%d capture=%s"):format(
                    receipt.id, def.item or def.weapon, kills, tostring(status)))
                return
            end
        end
    end
    if receipt.oneHpTarget and receipt.checks > 0 then
        local hp = samePlayer and attributeNumber(player:GetPropertyValue("AttributeSetBase"), "Health")
        if not hp or hp <= 0 or owned == nil then pendingReward = nil; return end
        local target = findBattleTarget(player:GetWorld())
        if target then
            local def, phase = originalEncounter(target.boss)
            if not BossRewards.takeFinisherRetry(receipt,def,phase,objectName(target.boss),target.boss:GetAddress(),target.hp) then
                pendingReward = nil
                return
            end
            local ok, applied = pcall(defeatBoss,player,target.boss)
            print(("[Shakemeng] Retried original one-HP finisher id=%s applied=%s"):format(receipt.id,tostring(ok and applied)))
            if not ok or not applied then pendingReward = nil; return end
        else
            -- The health bar may disappear before the native reward is granted.
            -- Observe the existing receipt without ever hitting a later actor.
            receipt.oneHpTarget = nil
        end
    end
    if owned ~= nil and receipt.checks < 400 then
        -- The existing 1.5-second game-thread poll checks this same receipt
        -- through native dialogue and reward pages for up to ten minutes.
        receipt.checks = receipt.checks + 1
    else
        pendingReward = nil
        print(("[Shakemeng] Final reward unconfirmed id=%s checks=%d"):format(receipt.id, receipt.checks))
    end
end

local function ownedMedicine(player)
    local slots = {}
    local backpack = backpackFor(player)
    if not backpack or not backpack:IsValid() then
        print("[Shakemeng] Medicine inventory unavailable: backpack subsystem")
        return slots
    end

    local owned,levels={},{}
    backpack.MedicineInfos:ForEach(function(key,value)
        local id=key:get():ToString()
        owned[#owned+1]=id
        levels[id]=value:get().CurrentLevel
    end)
    for slot,id in ipairs(Medicine.owned(generatedItems,owned)) do
        local def = Medicine.find(generatedItems, id)
        local current,maximum,display={},{},{}
        local readable=backpack:GetCurrentMedicineNum(FName(id),current,maximum,display)
        local maxUses=readable and maximum.MaxNum
        local item = { id = def and def.id or id, name = def and def.name or id, remaining = 0 }
        if type(maxUses) ~= "number" or maxUses < 0 or maxUses % 1 ~= 0 then
            item.unavailable = "无法读取次数"
        elseif def and Medicine.hasProfile(def) then
            local level=levels[id]
            local trainer
            if def.catalystHeal then
                local a = player:GetPropertyValue("AttributeSetBase")
                trainer = {attack=attributeNumber(a,"Attack"), maxHp=attributeNumber(a,"Health_Max")}
            end
            if type(level)=="number" and Medicine.configure(item,level+1,def.effect,def,trainer) then
                item.remaining = maxUses
            else
                item.unavailable = "无法匹配药效"
            end
        else
            item.unavailable = "效果待适配"
        end
        slots[slot] = item
        print(("[Shakemeng] Owned medicine slot=%d id=%s max=%s level=%s heal=%s status=%s"):format(
            slot, id, tostring(maxUses), tostring(item.effectLevel), tostring(item.healPercent),
            item.unavailable or "ready"))

    end
    return slots
end

-- Fraction of maximum Qi restored per second, and delay after a loss.
local emeiRecovery={rate=.1,delay=2}
local naturalQiByClass={
    BP_Monster_EMei_EMeiCi_C=emeiRecovery,
    BP_Monster_EMei_Sword_JianZhen_C=emeiRecovery,
    BP_Monster_EMei_Sword_NPC_C=emeiRecovery,
    BP_Monster_EMei_Sword_Top_C=emeiRecovery,
    BP_Monster_MoTian_LongZhu_02_C={rate=.2,delay=1},
}

-- The actual source move list also identifies inherited and separately collectible forms.
-- Only direct HP is scaled; compare complete moves including every contact (tools/audit_move_damage.lua).
local paidHitScalesByMoves={
    [generatedMoves["003_MaleThug"].variants.BP_Monster_MaleThug_Spear_Blue_C.moves]={["推开再刺"]=1.8, ["后撤戳1"]=1.225},
    [generatedMoves["006_GoldMaskMan"].moves]={["二连"]=1.25},
    [generatedMoves["008_GreatBladeMan"].variants.BP_Monster_HuoDaoDuiZhang_C.moves]={["特殊攻击-2连攻击"]=1.4915},
    [generatedMoves["025_FemaleThug"].variants.BP_Monster_FemaleThug_Fuhuai_C.moves]={["快前走2连"]=1.35, ["推后右挥"]=1.74},
    [generatedMoves["025_FemaleThug"].variants.BP_Monster_FemaleThug_RongZhuang_C.moves]={["推开再砍"]=1.914},
    [generatedMoves["025_FemaleThug"].variants.BP_Monster_FemaleThug_TwinHoe_C.moves]={["下砸"]=3.9858, ["二连砸"]=2.61},
    [generatedMoves["037_GuiChai"].moves]={["特殊攻击回旋斩"]=1.2858},
    [generatedMoves["046_Yuu"].moves]={["搅棍下劈"]=1.5},
    [generatedMoves["048_HookMan"].moves]={["前跳斩"]=1.74, ["后撤横扫"]=1.74, ["后撤横扫2"]=1.74},
    [generatedMoves["051_HookMan_P2"].moves]={["四手二连"]=1.6175, ["正面当身GP"]=1.6175},
    [generatedMoves["054_ZuoShang"].moves]={["脚踢转剑后撤"]=5.0224},
    [generatedMoves["061_GuWanYue"].moves]={["2练袖子连段"]=1.25, ["袖子小连招"]=1.62},
    [generatedMoves["063_ChiLian_P1"].moves]={["转转转拉开"]=1.5},
    [generatedMoves["069_GuiChai_Red"].moves]={["右跳攻击"]=1.74, ["后撤大横扫"]=1.74, ["后撤扔标"]=1.74},
    [generatedMoves["070_GuiChai_Cyan"].moves]={["绕右边三连击"]=1.35},
    [generatedMoves["070_GuiChai_Cyan"].variants.BP_Monster_GuiChai_Cyan_ShuangYue_C.moves]={["绕右边三连击"]=1.35},
    [generatedMoves["CanQu_BiHai"].moves]={["技能前飞3连击-非开盾时"]=1.5},
    [generatedMoves["DaTouWaWa"].variants.BP_Monster_DaTouWaWa_HengHengHeng_FengChe_C.moves]={["冲锋攻击"]=2.76},
    [generatedMoves["DaTouWaWa"].variants.BP_Monster_DaTouWaWa_HouHouHou_C.moves]={["S04-冲锋！"]=1.38},
    [generatedMoves["DaTouWaWa"].variants.BP_Monster_DaTouWaWa_WuWuWu_Special_C.moves]={["2连击"]=1.5, ["冲刺乱抓"]=1.5},
    [generatedMoves["DangHui"].moves]={["4连后撤-蓝眼-反击"]=1.485},
    [generatedMoves["FeiZei"].moves]={["近战-2连追击"]=1.98},
    [generatedMoves["FemaleDoll"].moves]={["歌女 · 重攻击 · 01"]=1.74},
    [generatedMoves["FemaleDoll"].variants.BP_Monster_FemaleDoll_GeNv_Ice_C.moves]={["歌女 · 重攻击 · 01"]=1.74},
    [generatedMoves["MaleDoll"].variants.BP_Monster_MaleDoll_Half_Up_C.moves]={["2连击"]=1.25},
    [generatedMoves["MaleDoll"].variants.BP_Monster_MaleDoll_Ice_C.moves]={["右滑前刺"]=1.725, ["转圈刺2"]=1.5},
    [generatedMoves["MaleDoll"].variants.BP_Monster_MaleDoll_YuGu_C.moves]={["寒冰乐师偶 · 技能 · 03"]=4.05},
}

-- 用解包招式表构造一只可出战的杀可梦。
--   1 个免费普攻，其他招式按页显示。
--   物种没有可用招式时退回一次普通攻击，不编造技能
local function buildFromSpecies(speciesId, opts)
    opts = opts or {}
    local entry = generatedMoves[speciesId]
    local variant = Roster.variant(entry,opts.class,opts.name)
    local profile = variant or entry
    local moves = variant and variant.moves or entry and entry.moves
    local actorClass=Roster.codexClass(entry,opts.class,opts.name)
    if not actorClass and entry and entry.actors and #entry.actors==1 then actorClass=entry.actors[1] end
    local parts=Roster.displayParts(entry,opts.class,opts.name)
    local shield=Roster.shield(entry,actorClass,parts,opts.nativeOpponent)
    local breakSeconds,shieldedStance,goldenArmor,breakBaseSeconds
    if not opts.nativeOpponent then
        breakSeconds,shieldedStance,goldenArmor,breakBaseSeconds=Accessories.breakSeconds(actorClass)
    end
    local recovery=not opts.nativeOpponent and naturalQiByClass[actorClass]
    local grab=not opts.nativeOpponent and DuelScene.commandGrab(actorClass)
    local attack,skills=Battle.moveSet(moves,opts.maxKillingIntent or 10,DuelMenu.moveName,shield,grab,
        not opts.nativeOpponent and actorClass=="BP_Monster_RenTuZi_Ice_C",paidHitScalesByMoves[moves])
    return {
        name = opts.name or (entry and entry.name) or speciesId,
        equipmentSlot = opts.equipmentSlot,
        displayAsset = opts.displayAsset and (variant and variant.displayAsset or opts.displayAsset),
        displayParts = parts,
        appearance = profile and profile.appearance,
        capsule = entry and entry.capsules and entry.capsules[actorClass],
        displayFitFraction = entry and entry.displayFitFraction,
        idlePose = variant and variant.idlePose or entry and entry.idlePose,
        displayYaw = opts.displayYaw,
        displayScale = opts.displayScale,
        maxHp = opts.maxHp or 100,
        maxKillingIntent = opts.maxKillingIntent or 10,
        killingIntent = opts.killingIntent or 5,
        speed = opts.speed or 2,
        attackPower = opts.attackPower,
        pressure = opts.pressure,
        nativeAttack = opts.nativeAttack,
        inflictionMax = opts.inflictionMax,
        healthLevelScale = opts.healthLevelScale,
        breakSeconds = breakSeconds,
        breakBaseSeconds = breakBaseSeconds,
        naturalQiRate = recovery and recovery.rate or nil,
        naturalQiDelay = recovery and recovery.delay or nil,
        shieldedStance = shieldedStance,
        goldenArmor = goldenArmor,
        noStanceBreak = not opts.nativeOpponent and Accessories.noStanceBreak[actorClass],
        impactStanceResist = not opts.nativeOpponent and actorClass=="BP_Monster_RenTuZi_Ice_C" and .5 or nil,
        armorWear = entry and entry.armorWear and entry.armorWear[actorClass],
        bloodResistances = opts.bloodResistances or entry and entry.bloodResistances and entry.bloodResistances[actorClass],
        poisonResistances = entry and entry.poisonResistances and entry.poisonResistances[actorClass],
        frostResistances = not opts.nativeOpponent and entry and entry.frostResistances and entry.frostResistances[actorClass],
        lightningResistances = opts.lightningResistance and {damage=opts.lightningResistance}
            or entry and entry.lightningResistances and entry.lightningResistances[actorClass],
        nativeQi = opts.nativeQi,
        attack = attack,
        skills = skills,
    }
end

local function rewardBlocksCombat()
    return pendingReward and not pendingReward.storyCheckpoint
end
local function refreshParticipants(session)
    if session.trainer or not session.boss:IsValid() then return end
    session.nativeActors=false
    local player=UEHelpers.GetPlayer()
    if not player or not player:IsValid() then return end
    local ok,members=pcall(Encounter.participants,player,session.boss,session.registered,session.pool,session.summonOwner,session.participants)
    if not ok then
        if session.participantError~=tostring(members) then
            print("[Shakemeng] Encounter participants unavailable: "..tostring(members))
            session.participantError=tostring(members)
        end
        return
    end
    local names={player={},boss={}}
    local supportGrabs=false
    for id,member in pairs(members) do
        local species,entry,class=speciesFor(member.pawn,member.class)
        local name=Encounter.displayName(class,entry)
        member.name=name
        if member.side=="boss" then
            local previous=session.participants and session.participants[id]
            if previous and previous.instance==member.instance and previous.class==member.class and previous.grabEligible~=nil then
                member.grabEligible=previous.grabEligible
            else
                member.grabEligible=DuelScene.hasPairedGrab(member.pawn,entry and entry.nativeFamily or species,Encounter.hasNativeAbility)
            end
            supportGrabs=supportGrabs or member.grabEligible
        end
        if name then table.insert(names[member.side],name) end
    end
    table.sort(names.player); table.sort(names.boss)
    session.allowNativeGrabs=session.primaryGrabs or supportGrabs
    -- participants excludes Soul and the current boss, even if their bars are registered.
    session.nativeActors=next(members)~=nil
    session.participants=members
    session.battle.supportNames=names
end

-- These bosses speak during a successful native grab. Keep Soul's HP protected
-- while allowing the original hit and paired animation to take place.
local grabDialogueBosses={
    BP_Monster_AHua_GuiTouDao_C=true,
    BP_Monster_PengMeng_Axe_C=true,
    BP_Monster_HuaQianXIao_C=true,
    BP_Monster_JingYe_C=true,
}

local function presentationError(session,reason)
    if activeSession~=session or not session.scene then return end
    print("[Shakemeng] Presentation error: "..tostring(reason))
    closeDuel("interrupted")
end

local function openCommandPage(session,page,message)
    if activeSession~=session or not session.scene then return end
    session.page=page
    session.busy=false
    session.hud:trainerStage(page=="lead" and "lead" or "battle")
    renderMenu(session,message)
end

local function withdrawDefeated(session,done)
    session.busy=true
    local battle=session.battle
    session.hud:render(battle,T("%s倒下了。",battle.player.monster.name),"")
    session.scene:withdrawPlayer(function()
        if activeSession==session and session.scene then done() end
    end,function(reason) presentationError(session,reason) end)
end

local function startDuel(trainer, partner, nativeTarget, carry, trainerName)
    if activeSession or rewardBlocksCombat() or EngineTickAvailable ~= true then return end
    local player = UEHelpers.GetPlayer()
    if not player or not player:IsValid() then return end
    local world = player:GetWorld()
    if not world or not world:IsValid() then return end
    if CameraFade.isCovering(UEHelpers.GetPlayerController()) or nativeBossMenuOpen(world) then return end
    local target, reason
    if trainer then
        if not trainer:IsValid() or trainer:GetWorld():GetAddress() ~= world:GetAddress() then return end
        local def = generatedMoves[partner.id]
        local hp = Roster.healthBase(def, partner.class, partner.name)
        target = {boss=trainer, hp=hp, maxHealth=hp, killingIntent=5, maxKillingIntent=10, name=partner.name}
    else
        if nativeTarget then target=nativeTarget else target, reason = findBattleTarget(world) end
    end
    if not target then
        print("[Shakemeng] Entry rejected: " .. reason)
        return
    end
    if not trainer and ((attributeNumber(player:GetPropertyValue("AttributeSetBase"), "Health") or 0) <= 0
        or nativeCinematic(world,UEHelpers.GetPlayerController())) then
        print("[Shakemeng] Waiting for the player to regain control in the original fight")
        return
    end
    local gameplay = StaticFindObject("/Script/Engine.Default__GameplayStatics")
    if gameplay:IsGamePaused(world) ~= false then return end

    -- Native stats were verified by v20; keep entry free of broad reflection dumps.
    local opponentId, worldId = objectName(target.boss), world:GetAddress()
    local maxHp = math.ceil(target.maxHealth)
    -- The native encounter can scale a boss above or below its catalogue HP.
    -- Convert its hits to companion HP units at the receiving end.
    local bossSid = partner and partner.id or speciesFor(target.boss,target.catalogueClass)
    local bossEntry = bossSid and generatedMoves[bossSid]
    local bossClass = partner and partner.class or target.catalogueClass or (not trainer and target.boss:GetClass():GetFName():ToString())
    local bossBase = Roster.healthBase(bossEntry,bossClass,target.name)
    local levelScale = (not trainer and bossBase and bossBase > 0 and maxHp > 0) and (maxHp / bossBase) or 1
    if not trainer then
        target.name=I18n.bossName(target.name,Encounter.displayName(bossClass,bossEntry))
    end
    local baseQi = Roster.statBase(bossEntry,bossClass,target.name,"qiBase","variantQi")
    local basePressure = Roster.statBase(bossEntry,bossClass,target.name,"pressureBase","variantPressure")
    local baseAttack = Roster.statBase(bossEntry,bossClass,target.name,"attackBase","variantAttack")
    local baseInfliction = Roster.statBase(bossEntry,bossClass,target.name,"inflictionBase","variantInfliction")
    local attackScale = target.nativeAttack and baseAttack and baseAttack > 0 and target.nativeAttack / baseAttack or 1
    local inflictionScale = target.inflictionMax and baseInfliction and baseInfliction > 0 and target.inflictionMax / baseInfliction or 1
    local nativeQi = trainer and (baseQi or 0) or target.maxKillingIntent
    local pressure = trainer and (basePressure or 0) or target.pressure
    local qiScale = nativeQi and baseQi and baseQi > 0 and nativeQi / baseQi or 1
    local pressureScale = pressure and basePressure and basePressure > 0 and pressure / basePressure or 1
    local team = {}
    if carry then
        for i,member in ipairs(carry.battle.team) do team[i]=member.monster end
    else
        local save, readError = NativeRoster.load()
        if not save then
            print("[Shakemeng] Roster unavailable: " .. tostring(readError))
            return
        end
        local speciesList = Roster.equipmentSlots(save, generatedMoves)
        local levels=read(NativeRoster.accessoryLevels) or {}
        local gear=read(function() return Accessories.equipped(backpackFor(player),levels,player.AbilitySystemComponent) end) or {}
        for position = 1, 6 do
            local id = speciesList[position]
            local entry = save.monsters[id]
            local def,speciesId = Roster.definition(save,id,generatedMoves)
            if def then
                local hpBase = Roster.healthBase(def, entry.class, entry.name)
                local ownAttack = Roster.statBase(def,entry.class,entry.name,"attackBase","variantAttack")
                team[#team + 1] = Accessories.apply(buildFromSpecies(speciesId, {
                    class = entry.class,
                    equipmentSlot = position,
                    name = Roster.displayName(speciesId,entry,def),
                    displayAsset = def.displayAsset or (entry.assetPath ~= "" and entry.assetPath) or nil,
                    maxHp = hpBase and math.max(1,math.floor(hpBase)) or 18000,
                    nativeQi = (Roster.statBase(def,entry.class,entry.name,"qiBase","variantQi") or 0) * qiScale,
                    pressure = (Roster.statBase(def,entry.class,entry.name,"pressureBase","variantPressure") or 0) * pressureScale,
                    nativeAttack = (ownAttack or 0) * attackScale,
                    inflictionMax = (Roster.statBase(def,entry.class,entry.name,"inflictionBase","variantInfliction") or 0) * inflictionScale,
                    maxKillingIntent = 10, killingIntent = 5, speed = 2,
                    attackPower = Roster.attackPower(ownAttack,def.attackBase),
                }),gear)
            end
        end
    end
    if #team == 0 then
        if Notice.open(player, UEHelpers.GetPlayerController()) and not trainer then
            enteredBoss=bossRecord(target.boss)
            queuedBoss=nil
        end
        return
    end
    local boss = buildFromSpecies(bossSid or "", {
        class = bossClass,
        nativeOpponent = not trainer,
        name = target.name or "野生 Boss",
        displayAsset = bossEntry and bossEntry.displayAsset,
        attackPower = Roster.attackPower(baseAttack,bossEntry and bossEntry.attackBase),
        maxHp = maxHp,
        healthLevelScale = levelScale, bloodResistances = target.bloodResistances, lightningResistance=target.lightningResistance,
        nativeQi = nativeQi, pressure = pressure,
        nativeAttack = target.nativeAttack or baseAttack, inflictionMax = target.inflictionMax or baseInfliction,
        maxKillingIntent = math.ceil(target.maxKillingIntent or 0),
        killingIntent = math.ceil(target.killingIntent or 0),
        speed = 1,
    })
    boss.hp = math.ceil(target.hp)
    -- 名册可能只有一只，第二个位置要做空值保护
    local secondSkills = team[2] and #team[2].skills or 0
    print(("[Shakemeng] Duel setup species=%s bossMoves=%d teamSkills=%d/%d teamSize=%d"):format(
        tostring(bossSid), #boss.skills, #team[1].skills, secondSkills, #team))
    local function bossHealth()
        if target.pool then
            if target.pool:IsValid() then return target.pool:GetPoolHealth() end
        elseif target.boss:IsValid() then
            return attributeNumber(target.boss:GetPropertyValue("AttributeSetBase"),"Health")
        end
    end
    local battle, failure = encounter:start({
        mode = trainer and "npc" or "boss", trainerId = trainer and opponentId,
        bossId = not trainer and opponentId, worldId = worldId, bossMaxHp = target.maxHealth, inBossBattle = not trainer,
        playerTeam = team, bossMonster = boss, bossHealth = not trainer and bossHealth or nil,
        companionDamageScale = not trainer and 1 / levelScale or nil,
        equippedItems = not carry and ownedMedicine(player) or {},
        previousBattle = carry and carry.battle,
    })
    if not battle then error(failure) end
    if not carry then duelNumber = duelNumber + 1 end
    local session = {
        id = carry and carry.id or duelNumber, battle = battle, gameplay = gameplay, world = world, worldId = worldId,
        playerAddress = player:GetAddress(), bossAddress = target.boss:GetAddress(), bossId = not trainer and opponentId,
        bossSpeciesId = bossSid, bossName = boss.name,
        primaryGrabs = not trainer and (grabDialogueBosses[bossClass] == true or
            DuelScene.hasPairedGrab(target.boss,bossEntry and bossEntry.nativeFamily or bossSid,Encounter.hasNativeAbility)),
        trainer = trainer, trainerId = trainer and opponentId, trainerName = trainerName or "训练家",
        trainerRewardKey = trainer and TrainerRewards.identity(trainer),
        boss = not trainer and target.boss,
        pool = target.pool, poolAddress = target.pool and target.pool:GetAddress(), registered=target.registered,
        memberTurns=target.groupLeader and (carry and carry.memberTurns or {}),
        page = carry and (battle.player.hp>0 and "root" or "replace") or "lead",
    }
    session.allowNativeGrabs=session.primaryGrabs
    activeSession = session
    if trainer then
        local mapId,map=Trainers.currentMap(trainer)
        local events=worldSubsystem(trainer,"/Script/ProjectPBZ.EventPipelineManager")
        session.trainerChapter=TrainerRewards.chapter(mapId,function(tag)
            return events and events:IsValid() and read(function() return events:HasTagWithOutSource({TagName=FName(tag)}) end)
        end,objectName(world),map)
        print(("[Shakemeng] NPC reward map=%s chapter=%d"):format(tostring(mapId),session.trainerChapter))
    end
    gameplay:SetGamePaused(world, true)
    if gameplay:IsGamePaused(world) ~= true then
        closeDuel("interrupted")
        return
    end
    if not trainer then
        battle.bossFrozen=function()
            local pawn=session.boss
            if not pawn:IsValid() then return false end
            local asc=pawn.AbilitySystemComponent
            return asc:IsValid() and asc:HasMatchingGameplayTag({TagName=FName("CharacterState.StatusInfliction.Frost.Effect")})
        end
        battle.boss.nativeToxinFactor=function()
            local pawn=session.boss
            if not pawn:IsValid() then return end
            local attr=pawn.AttributeSetBase
            local resistance=attributeNumber(attr,"Resistance_Toxin")
            local additive=attributeNumber(attr,"TakenAdditiveMultiplier_Toxin")
            if resistance and additive then return DrinkEffects.toxinDamageFactor(resistance,additive) end
        end
        local poisonTags={}
        for i=1,3 do poisonTags[i]={TagName=FName("CharacterState.StatusInfliction.Poison.Phase"..i)} end
        battle.bossPoisonPhase=function()
            local pawn=session.boss
            if not pawn:IsValid() then return end
            local asc=pawn.AbilitySystemComponent
            if asc and asc:IsValid() then
                for i=3,1,-1 do if asc:HasMatchingGameplayTag(poisonTags[i]) then return i end end
            end
        end
        local frostResistance
        battle.bossFrostStatus=function()
            if not frostResistance or not frostResistance:IsValid() then
                frostResistance=StaticFindObject("/PBZCombatAsset/Prototypes/GameplayEffects/Inflictions/GE_Frost_Resistance_Mob.GE_Frost_Resistance_Mob_C")
            end
            return Encounter.frostStatus(session.boss,attributeNumber,frostResistance)
        end
        local thunderEffect
        local paralysisEffect,paralysisResistance
        battle.bossElectrifiedStatus=function()
            local pawn=session.boss
            if not pawn:IsValid() then return end
            local asc=pawn.AbilitySystemComponent
            if not asc or not asc:IsValid() then return end
            local root="/PBZCombatAsset/Prototypes/GameplayEffects/Inflictions/"
            if not paralysisEffect or not paralysisEffect:IsValid() then
                paralysisEffect=StaticFindObject(root.."GE_Electrified_Mob.GE_Electrified_Mob_C")
            end
            if paralysisEffect and paralysisEffect:IsValid() and asc:GetGameplayEffectCount(paralysisEffect,nil,false)>0 then
                return {active=true}
            end
            if not paralysisResistance or not paralysisResistance:IsValid() then
                paralysisResistance=StaticFindObject(root.."GE_Electrified_Resistance_Mob.GE_Electrified_Resistance_Mob_C")
            end
            local resistant=paralysisResistance and paralysisResistance:IsValid() and asc:GetGameplayEffectCount(paralysisResistance,nil,false)>0
            local meter=attributeNumber(pawn.AttributeSetBase,"Electrified_Accumulation") or 0
            local limit=attributeNumber(pawn.AttributeSetBase,"Infliction_Max") or 0
            if limit>0 and (meter>0 or resistant) then
                return {percent=math.min(99,math.ceil(100*meter/limit)),meter=meter,resistant=resistant}
            end
        end
        battle.bossThunderPercent=function()
            local pawn=session.boss
            if not pawn:IsValid() then return end
            local meter=attributeNumber(pawn.AttributeSetBase,"Thunder_Accumulation") or 0
            if meter<=0 then return end
            local limit=attributeNumber(pawn.AttributeSetBase,"Infliction_Max") or 0
            if limit>0 then return math.min(100,math.ceil(100*meter/limit)) end
        end
        session.statusActionLabel=function()
            if battle.bossFrostStatus() then return "冰冻状态结算中。" end
            if battle.bossElectrifiedStatus() then return "麻痹状态结算中。" end
            local pawn=session.boss
            if pawn:IsValid() then
                if (attributeNumber(pawn.AttributeSetBase,"Thunder_Accumulation") or 0)>0 then return "引雷状态结算中。" end
                if not thunderEffect or not thunderEffect:IsValid() then
                    thunderEffect=StaticFindObject("/PBZCombatAsset/Prototypes/GameplayEffects/Inflictions/GE_Thunder.GE_Thunder_C")
                end
                if thunderEffect and thunderEffect:IsValid() and pawn.AbilitySystemComponent:GetGameplayEffectCount(thunderEffect,nil,false)>0 then
                    return "引雷状态结算中。"
                end
            end
        end
        session.hitSupport=function(pawn,amount)
            local before=attributeNumber(pawn:GetPropertyValue("AttributeSetBase"),"Health")
            if not before or before<=0 then return 0 end
            local dead,after=defeatBoss(player,pawn,math.min(amount,before))
            local confirmedKill=dead==true and type(after)=="number" and after<=0
            return dead and before or type(after)=="number" and math.max(0,before-after) or 0,confirmedKill
        end
        session.def,session.nativeStage=originalEncounter(target.boss)
        if session.def and session.def.execution and session.def.arena and session.nativeStage=="final" then
            session.executionSpots={boss=actorSpot(target.boss),player=actorSpot(player)}
        end
        session.group=carry and carry.group
        session.guards=carry and carry.guards
        if carry and session.def and session.def.interlude and session.nativeStage=="first" then
            session.interludeHost=carry.interludeHost or carry.source
        end
        if target.summoner then
            session.summonOwner=target.summoner
            session.summoner=carry and sameBoss(carry.summoner,target.summoner) and carry.summoner or bossRecord(target.summoner)
        end
        if carry then releasePhaseGuard() end
        enteredBoss=bossRecord(target.boss)
        queuedBoss,phaseCarry=nil,nil
        local class=objectName(target.boss:GetClass()):match("^%S+ (.+)$")
        battle.nativeContactRecovery=function(effectPath)
            if not sameBoss(enteredBoss,session.boss) then return 0 end
            local asc=session.boss.AbilitySystemComponent
            local effect=LoadAsset(effectPath)
            local before=bossHealth()
            if not before or before<=0 or not asc or not asc:IsValid() or not effect or not effect:IsValid() then return 0 end
            asc:BP_ApplyGameplayEffectToTarget(effect,asc,1,{})
            return math.max(0,math.ceil(bossHealth() or before)-math.ceil(before))
        end
        battle.nativeHit=function(hp,damage,pressure,chaosPressure,frost,thunder,lightning,poison,paralysis)
            local actor=session.boss
            if not sameBoss(enteredBoss,actor) then error("original boss changed during turn") end
            if playingPhaseMontage(actor,session.def) then
                session.sameAfterCinematic=true
                return 0,true,nil,0
            end
            local attr=actor:GetPropertyValue("AttributeSetBase")
            local nativeHP=target.pool and target.pool:GetPoolHealth() or assert(attributeNumber(attr,"Health"))
            local floor=not target.pool and attributeNumber(attr,"Health_Min") or 0
            local stage=session.nativeStage
            if session.summoner and not sameBoss(session.summoner,actor) then stage="first" end
            if session.def and session.def.nextOpponent and damage>=hp and floor<=0 then
                session.group={members=session.def.nextOpponent,index=1}
            end
            local branchFloor=BossRewards.branchHealthFloor(session.def,stage,hp,damage,target.maxHealth)
            if branchFloor then
                local events=worldSubsystem(player,"/Script/ProjectPBZ.EventPipelineManager")
                if events and events:IsValid() and events:HasTagWithOutSource({TagName=FName(session.def.branchTag)}) then
                    session.group={members=session.def.nextGroup,index=1}
                    floor=math.max(floor,branchFloor)
                end
            end
            if damage>=hp and session.def and session.def.branchWeapon and stage=="final" then
                local members=BossRewards.branchGroup(session.def,stage,backpackFor(player),FName(session.def.branchWeapon))
                if members then session.group={members=members,index=1} end
            end
            if session.group and Encounter.hasLaterOpponent(session.group) then stage="first" end
            if damage>=hp and floor<=0 and not session.group and not session.summoner and stage~="first" then
                session.remainingBars=Encounter.remainingBars(session.bossAddress,session.worldId,session.registered)
                if session.remainingBars then stage="first" end
            end
            local finishMax=session.def and session.def.finishFraction and attributeNumber(attr,"Health_Max")
            local kind,loss,amount,threshold=BossRewards.duelHit(class,session.def,stage,hp,damage,nativeHP,floor,finishMax)
            if kind=="native_finish_window" then
                session.hitFloor,session.finishStrike=threshold,amount
                return loss,true,nil,0
            end
            if kind=="phase" then
                session.hitFloor,session.phaseDamage=threshold,amount
                return loss,true,nil,0
            end
            if kind=="final" then return loss,false,true,0 end
            local nativePressure=session.def and session.def.nativeBreakDialogue and math.max(0,(pressure or 0)-(chaosPressure or 0))
            if amount==0 and (poison or 0)<=0 and (paralysis or 0)<=0 and (not chaosPressure or chaosPressure<=0 or session.pool) then return loss,false,nil,0 end
            local beforeQi=chaosPressure and chaosPressure>0 and not session.pool and attributeNumber(attr,"Shachi")
            local dead,after=defeatBoss(player,actor,amount,session.pool,nativePressure,nil,chaosPressure,frost,thunder,math.min(amount,lightning or 0),poison,paralysis)
            if dead then return hp,true,nil,0 end
            assert(type(after)=="number","native round damage unavailable")
            local cinematic=nativeCinematic(world,UEHelpers.GetPlayerController()) or playingPhaseMontage(actor,session.def)
            session.sameAfterCinematic=cinematic and session.nativeStage~="first"
            local phase=cinematic or not session.group and queuedBoss~=nil and not session.registered and not sameBoss(queuedBoss,actor)
            local afterQi=beforeQi and attr:IsValid() and attributeNumber(attr,"Shachi")
            return math.max(0,hp-math.ceil(after)),phase,false,afterQi and math.max(0,beforeQi-afterQi) or 0
        end
    end
    local wildIdle = not trainer and boss.idlePose
    -- The serpent's native HP bar can follow an invisible double during a move.
    local serpentDisplay = not trainer and bossClass == "BP_Monster_ChiLian_P2_C" and boss
    session.scene = DuelScene.new(world, UEHelpers.GetPlayerController(), player, target.boss, team, trainer and boss, wildIdle, serpentDisplay,
        trainer and Trainers.keepsNativePose(trainer))
    battle.bossCanGuard=nil
    battle.nativeShield=nil
    battle.fogInRange=function(radius,at,events) return session.scene:fogInRange(radius,at,events) end
    battle.groundPosition=function(side,at,events) return session.scene:groundPosition(side,at,events) end
    battle.drinkTargetInRange=function(radius) return session.scene:opponentInRange(radius) end
    battle.drinkCharm=function(actor,_,rank)
        local result=Accessories.drawDrink(rank)
        return result,Accessories.drinkVitals(actor,rank,result)
    end
    battle.drinkEffects=DrinkEffects
    battle.drinkCanLock=function()
        if session.trainer then return battle.boss.hp>0 end
        local boss=session.boss
        if not boss:IsValid() or not sameBoss(enteredBoss,boss) then return false end
        return read(function()
            local utils=StaticFindObject("/Script/SGameCombatSystem.Default__TargetingUtils")
            local component=player:GetComponentByClass(StaticFindObject("/Script/SGameCombatSystem.TargetingComponent"))
            if not utils:IsValid() or not component:IsValid() then return false end
            local data={}
            return utils:GetPrimaryTargetingData(boss,{TagName=FName("Targeting.Target.Combat")},data)
                and component:IsTargetValid({TagName=FName("Targeting.Validator.Combat.Default")},data)
        end)==true
    end
    battle.nearbyBleedActive=function()
        if not player:IsValid() then return false end
        local asc=player.AbilitySystemComponent
        return asc and asc:IsValid() and asc:HasMatchingGameplayTag({TagName=FName("CharacterState.Buff.AccessoryBleed.PlayerActive")})
    end
    battle.readBossState=not trainer and function(target,gear,pawn)
        pawn=pawn or session.boss
        target.mounted,target.attacking,target.capsuleDistance,target.nativeBloodAmp=nil,nil,nil,nil
        if not pawn:IsValid() then return end
        local asc=pawn.AbilitySystemComponent
        if not asc or not asc:IsValid() then return end
        local function has(tag) return asc:HasMatchingGameplayTag({TagName=FName(tag)}) end
        if gear.brokenDamage then target.broken=has("CharacterState.Stand.Break") end
        if gear.mountedDamage then target.mounted=has("Driver.Driving") or has("CharacterType.Animal.Horse") end
        if gear.attackingBonus or gear.nearbyBleed then target.attacking=has("CharacterState.Action.Phase.Act") or has("CharacterState.Action.Phase.Start") end
        if gear.nearbyBleed then target.nativeBloodAmp=has("CharacterState.Buff.AccessoryBleed.EnemyAmped") end
        if gear.distanceDamage then
            target.capsuleDistance=read(function()
                return StaticFindObject("/Script/SGameUtils.Default__ActorUtils"):GetCapsuleDistance(player,pawn)
            end)
        end
    end or nil
    if not trainer and boss.skills[#boss.skills] and boss.skills[#boss.skills].guard then
        local actor=session.boss
        local tag={TagName=FName("CharacterState.AbilityState.Shield.Broken")}
        local function shieldValue()
            if actor:IsValid() then return attributeNumber(actor.AttributeSetBase,"Shield") end
        end
        battle.nativeShield={read=shieldValue,wear=function(before,wear,passiveClass)
            local current=shieldValue()
            if not current then return false end
            local asc=actor.AbilitySystemComponent
            if asc:HasMatchingGameplayTag(tag) then return true end
            local remaining=math.max(0,before-wear)
            local owner
            if remaining==0 or current<=0 then
                for _,ability in ipairs(FindAllOf(passiveClass) or {}) do
                    local avatar=ability:GetAvatarActorFromActorInfo()
                    if avatar and avatar:IsValid() and avatar:GetAddress()==actor:GetAddress() then owner=ability;break end
                end
                if not owner then return false end
            end
            -- Native damage may already have deducted some durability on this hit.
            if current>remaining then
                local effect=LoadAsset("/PBZCombatAsset/ActorData/Mobs/Luanshi/GE/Luanshi/GE_Luanshi_Shield_Reducing.GE_Luanshi_Shield_Reducing_C")
                local attribute=effect:GetCDO().Modifiers[1].Attribute
                local util=StaticFindObject("/Script/SGameAttributes.Default__AttributeUtils")
                util:ModifyCharacterAttributeValue(actor,attribute,0,remaining-current)
            end
            if owner and shieldValue()==0 and not asc:HasMatchingGameplayTag(tag) then owner:OnShieldBroken(player) end
            return asc:HasMatchingGameplayTag(tag)
        end}
        battle.bossCanGuard=function()
            return actor:IsValid() and not actor.AbilitySystemComponent:HasMatchingGameplayTag(tag)
                and session.scene:holdsOriginalShield(actor)
        end
    end
    if carry then session.scene:resumeParty(battle) end
    session.hud = DuelMenu.new(world, UEHelpers.GetPlayerController(), nil, true)
    session.scene.flowerCountdown=function(side,seconds) session.hud:showFlowerTime(side,seconds) end
    session.scene.commandHud=session.hud.widget
    if trainer then
        session.hud:trainerStage("intro")
        session.busy=true
        session.sceneCue="opponent"
        session.cueAt=gameplay:GetRealTimeSeconds(world)+1.5
    elseif not carry and not target.sawIntro then
        session.hud:trainerStage("opponent")
        session.scene:showWildOpponent()
        session.busy=true
        session.sceneCue="lead"
        session.cueAt=gameplay:GetRealTimeSeconds(world)+0.85
    else
        session.hud:trainerStage(carry and "battle" or "lead")
    end
    refreshParticipants(session)
    local function mayResumeVoice()
        return gameplay:IsGamePaused(world) and not nativeCinematic(world,session.scene.pc)
            and not nativeBossMenuOpen(world) and not session.hud:syncSettings(session,gameplay:GetRealTimeSeconds(world),true)
    end
    session.scene.onClock = function(now)
        if activeSession~=session or pendingResume then return end
        local hud=session.hud
        if (session.nativeAction or not session.busy or session.sceneCue or session.scene.handoff)
            and playingPhaseMontage(session.boss,session.def) then
            session.sameAfterCinematic=true
            closeDuel("phase")
            return
        end
        local action=session.nativeAction
        local covered=not action and hud:syncSettings(session,now)
        session.scene.handoffCovered=covered
        if session.sceneCue then
            hud:padEvent(session.scene.pc,true,now)
            if covered then
                session.cueCoveredSince=session.cueCoveredSince or now
                return
            end
            if session.cueCoveredSince then
                session.cueAt=session.cueAt+now-session.cueCoveredSince
                session.cueCoveredSince=nil
            end
            if now<session.cueAt then return end
            local cue=session.sceneCue
            session.sceneCue=nil
            if cue=="result" then closeDuel("completed"); return end
            if cue=="opponent" then
                hud:trainerStage("opponent")
                hud:render(battle,T("%s派出了%s！",session.trainerName,session.bossName),"")
                session.scene:sendTrainerPartner(function()
                    if activeSession~=session or not session.scene then return end
                    session.scene:showBattleView()
                    openCommandPage(session,"lead")
                end,function(reason) presentationError(session,reason) end)
                return
            end
            session.scene:showBattleView()
            openCommandPage(session,"lead")
            return
        end
        if not action and not covered and not session.busy and hud.fontLanguage~=I18n.language() then
            renderMenu(session)
        end
        local grabVoice=session.scene.commandGrabView and session.scene.commandGrabView.voiceSent
        if not session.trainer or grabVoice then
            local resume=not action and (not session.busy or grabVoice) and not covered and mayResumeVoice or nil
            local visible=session.scene:hasOriginalSubtitle(now,resume,covered)
            hud:reserveSubtitleSpace(visible,session.scene.subtitleWidget,now,session.scene.otherSubtitles)
        end
        if action then
            local gameTime=session.gameplay:GetTimeSeconds(session.world)
            if gameTime>=action.nextMemberCheck then
                refreshParticipants(session)
                action.nextMemberCheck=gameTime+1
            end
            local current=session.battle.boss.hp
            local originalEnded=not session.boss:IsValid() or current<=0
            local paired=not originalEnded and (action.startedPaired or session.allowNativeGrabs) and session.battle.player.hp>0 and
                session.scene:updateGrab(action,session.boss,hud,session.participants)
            local cinematic=read(function() return action.pc.bCinematicMode end)==true or skipPromptVisible(session.world)
            if cinematic and not paired or originalEnded then
                NativeAction.stop(session)
                session.sameAfterCinematic=cinematic
                if originalEnded then Encounter.recordGroupDeath(session.group,session.boss) end
                if originalEnded and session.nativeStage~="first" and not session.group then
                    session.remainingBars=action.otherBars and Encounter.remainingBars(
                        session.bossAddress,session.worldId,session.registered,action.otherBars)
                    local guards=session.knownGuards
                    local survivor=guards and findBattleTarget(session.world,nil,nil,guards)
                    if survivor then
                        session.guards=guards
                        session.remainingBars=Encounter.remainingBars(session.bossAddress,session.worldId,survivor.registered)
                    end
                end
                if originalEnded and session.nativeStage~="first" and not session.remainingBars
                    and not (session.group and Encounter.hasLaterOpponent(session.group))
                    and not (session.summoner and not sameBoss(session.summoner,session.boss)) then
                    closeDuel("native_victory")
                else closeDuel("phase",originalEnded) end
                return
            end
            NativeAction.sample(session,false)
            hud:syncNativeAction(session.battle,now)
            if session.battle.player.hp<=0 or gameTime>=action.finishAt and not paired or session.gameplay:IsGamePaused(session.world) then
                session.scene:endGrab()
                session.gameplay:SetGamePaused(session.world,true)
                if not session.gameplay:IsGamePaused(session.world) then closeDuel("interrupted");return end
                NativeAction.stop(session,true)
                if session.battle.winner then closeDuel("completed") else action.completed() end
            end
            return
        end
        local event = hud:padEvent(session.scene.pc, covered or session.busy, now)
        if event and not hud:syncSettings(session,now,true) then
            local command
            if event=="click" then
                command=hud:mouseCommand(session.scene.pc,session.world)
            elseif event=="mouse_back" then
                command=0
            else
                hud:releaseMouse()
                command=hud:padCommand(event)
            end
            if command ~= nil then
                local ok, failure = pcall(selectAction, command)
                if not ok then
                    print("[Shakemeng] Duel error: " .. tostring(failure))
                    pcall(closeDuel, "interrupted")
                end
            end
        end
    end
    print("[Shakemeng] HUD created")
    if trainer then
        session.hud:render(battle,T("%s向你发起了挑战！",session.trainerName),"")
    elseif session.sceneCue=="lead" then
        session.hud:render(battle,T("%s现身了。",session.bossName),"")
    elseif carry and battle.player.hp<=0 then
        withdrawDefeated(session,function() openCommandPage(session,"replace") end)
    else
        local refilled=carry and carry.refilledMedicine
        renderMenu(session,refilled and T("%s因击败对手恢复了 1 次本局用量。",refilled))
    end
    print(("[Shakemeng] %s duel id=%d name=%s hp=%d maxHP=%d"):format(
        trainer and "NPC trainer" or "Wild Boss", session.id, boss.name, boss.hp, boss.maxHp))
end

local choices = {
    root = "1  战斗\n2  杀可梦\n3  道具\n0  撤退",
    retreat = "1  确认撤退\n0  继续对决",
}
local prompts = {
    lead = "选择首发杀可梦。",
    switch = "选择队员。换宠占一回合。",
    replace = "当前杀可梦已倒下。请选择替补。",
    battle = "选择招式。",
    item = "选择要使用的道具。",
    retreat = "撤退后将恢复原版 Boss 战。",
}
local errors = {
    unavailable_guard = "盾牌已无法举起。",
    fog_cooldown = "毒雾仍在冷却。",
    flower_cooldown = "花阵仍在冷却。",
    requires_shield = "这招需要持盾。",
    requires_broken_shield = "失去盾牌后才能使用这招。",
    insufficient_killing_intent = "杀气不足。",
    item_unavailable = "这个槽位没有可用道具。",
    no_recovery_needed = "当前无需回复。",
    unavailable_monster = "请选择另一只存活的队员。",
}

renderMenu = function(session, message, focusCommand)
    if session.trainer and not message then
        if session.page == "lead" then message = "选择首发杀可梦。"
        elseif session.page == "retreat" then message = "撤退后将回到原版对话。" end
    end
    local options = T(choices[session.page])
    if session.page == "battle" then
        -- 招式来自解包表：1 为普通攻击（无消耗），2 起为技能。
        local monster = session.battle.player.monster
        local basic,basicSlot=session.battle:basicMove("player")
        local cooldown=session.battle:barrageCooldown("player")
        if not message and cooldown>0 then
            message=T("%s　冷却剩余回合：%d",monster.attack.name,cooldown)
        end
        local lines = { T("1  %s", basic and basic.name or "攻击") }
        for i, move in ipairs(monster.skills) do
            local text=T("%d  %s   杀气 %.12g", i + 1, move.name, i==basicSlot and 0 or move.cost)
            local skillCooldown=session.battle:skillCooldown("player",move)
            if skillCooldown>0 then
                local remaining=skillCooldown==1 and T("冷却 1 回合") or T("冷却 %d 回合",skillCooldown)
                text=text.."  "..remaining
            end
            if not session.battle:shieldAllows("player",move) then
                text=text.."  "..T(move.needsShield==false and "需失盾" or "需持盾")
            end
            lines[#lines+1]=text
        end
        lines[#lines + 1] = T("0  返回")
        options = table.concat(lines, "\n")
    elseif session.page == "item" then
        local lines = {}
        if #session.battle.items==0 then message=message or "当前没有可用药瓶。" end
        local first,last,page,pages=Medicine.page(#session.battle.items,session.itemPage)
        if focusCommand==nil and session.hud.commandPage~="item" then
            focusCommand=Medicine.initialCommand(session.battle.items,page)
        end
        for slot=first,last do
            local row=slot-first+1
            local item = session.battle.items[slot]
            if item and item.definition.unavailable then
                lines[#lines + 1] = T("%d %s（%s）", row,
                    item.definition.name, item.definition.unavailable)
            elseif item then
                local effect = item.definition.menuEffect
                lines[#lines + 1] = T("%d %s ×%d%s", row,
                    item.definition.name or item.definition.id, item.remaining, effect and "  "..T(effect) or "")
            end
        end
        if page>1 then lines[#lines+1]=T("4 上一页") end
        if page<pages then lines[#lines+1]=T("5 下一页") end
        lines[#lines + 1] = T("0 返回")
        options = table.concat(lines, "\n")
    elseif not options then
        local teamOptions = {}
        for slot, member in ipairs(session.battle.team) do
            local state = member.hp <= 0 and "✕ " or ""
            if session.page == "switch" and slot == session.battle.playerSlot then state = "● " end
            if not focusCommand and session.hud.commandPage ~= session.page and member.hp > 0
                and (session.page ~= "switch" or slot ~= session.battle.playerSlot) then
                focusCommand = member.position
            end
            teamOptions[#teamOptions + 1] = T("%d %s%s  %d/%d",
                member.position, state, member.monster.name, member.hp, member.monster.maxHp)
        end
        -- 队员占 1–6，撤退/返回放 0（0 只在有待恢复会话时才响应，平时空着）
        if #teamOptions < 6 then
            teamOptions[#teamOptions + 1] = T(session.page == "switch" and "0 返回" or "0 撤退")
            if not focusCommand and session.page=="switch" and session.hud.commandPage~=session.page then
                focusCommand=0
            end
        else
            local back=T(session.page=="switch" and "0 / B / ○ / 右键：返回" or "0 / B / ○ / 右键：撤退")
            message = T(message or prompts[session.page]) .. "   " .. back
        end
        options = table.concat(teamOptions, "\n")
    end
    if not message and session.trainer and session.page == "retreat" then message = "确认结束这场训练家对战？" end
    if session.page=="lead" then
        local gear=session.battle.player.monster.gear
        if gear and gear.unsupportedSlots then
            message=T(message or prompts.lead).."  "..T("饰品格 %s：未适配",gear.unsupportedSlots)
        end
    end
    session.hud:render(session.battle, message or prompts[session.page] or "请选择本回合指令。", options, nil, session.page, focusCommand)
end

local function playAction(session, kind, slot)
    local battle = session.battle
    local gear=battle.player.monster.gear
    if gear and (gear.executionPerStack or gear.perfectGuardBonus or gear.weaponSwitchResist) then
        local ok,why=pcall(function()
            local player=UEHelpers.GetPlayer()
            Accessories.refreshDamageWindows(gear,player.AbilitySystemComponent,session.world,(battle.round-1)*Battle.roundSeconds)
        end)
        if not ok then
            if gear.executionWindow then gear.executionWindow.bonus=0 end
            if gear.perfectGuardWindow then gear.perfectGuardWindow.bonus=0 end
            if gear.weaponSwitchWindow then gear.weaponSwitchWindow.bonus=0 end
            if not session.damageWindowReadError then print("[Shakemeng] Timed accessory effect unavailable: "..tostring(why)) end
        end
        session.damageWindowReadError=not ok
    end
    local bossCommand = battle:chooseBossAction()
    local result, failure = battle:playRound({ kind = kind, slot = slot }, bossCommand)
    if not result then
        renderMenu(session, errors[failure] or "当前无法执行该指令。")
        return
    end
    print(string.format("[Shakemeng] Duel round id=%d round=%d action=%s slot=%d hp=%d opponent=%d winner=%s",
        session.id, result.round, kind, battle.player.position, battle.player.hp, battle.boss.hp, tostring(result.winner)))
    session.busy = true
    session.hud.playingRound=true
    session.hud:hideCommands()
    session.scene.roundFinish=result.round*Battle.roundSeconds
    local previousChain,chainHits,chainDamage=nil,0,0
    session.scene:present(result.events, function(event)
        local name = event.side == "player" and battle.player.monster.name or battle.boss.monster.name
        local targetName = event.side == "player" and battle.boss.monster.name or battle.player.monster.name
        local moveName = DuelMenu.narratedMove(event) or "攻击"
        local message,ordinaryChainCaption
        if event.kind == "switch" then message = T("上场吧，%s！",name)
        elseif event.kind == "skill_interrupted" then
            message = T("%s杀气不足，未能使出%s。",name,moveName)
        elseif event.kind=="frozen" then
            message=T("%s被冰冻，无法行动。",name)
        elseif event.fog then
            message=T("%s释放了毒雾。",name)
        elseif event.guard then
            message=T("%s举起了盾牌。",name)
        elseif event.armorWear then
            message=T("%s的%s削减了 %g 点护体耐久。",name,moveName,math.floor(event.armorWear*100+.5)/100)
            if event.armorBroken then message=message..T(" 护体破碎了！") end
            if event.damage>0 then message=message..T(" 造成 %d 点伤害。",event.damage) end
        elseif event.blocked then
            message=T("%s的%s击中盾牌，造成 %d 点伤害。",name,moveName,event.damage)
            if event.shieldBroke then message=message..T(" 盾牌破碎了。") end
            if event.counterDamage>0 then message=message..T(" 尖刺使%s损失 %d 点生命。",name,event.counterDamage) end
        elseif event.absorbed then
            message=T("百战魔躯挡下了%s。",moveName)
        elseif event.evaded then
            message = T("%s使出了%s，目标处于无形状态，未命中。",name,moveName)
        elseif event.bladeMissed then
            message=T("%s挥刀落空，在目标脚下布下了花阵。",name)
        elseif event.kind == "item" then
            message = T("%s使用了%s。",name,event.moveName or "回复道具")
            if (event.healing or 0)>0 then message=message..T(" 生命 +%d。",event.healing) end
            if event.duelNote then message=message.." "..T(event.duelNote) end
            if event.cleansed then message=message..T(" 已解除自燃。") end
            if event.frostCleanseMessage then message=message..T(event.frostCleanseMessage) end
            if event.cleansedElectrified then message=message..T(" 已清除麻痹积累。") end
        elseif event.kind == "burn" then
            message = T("%s受到自燃，生命 −%d。",name,event.selfDamage)
        elseif event.kind == "drink_charm" then
            local names={FullRegen="回春",Shockwave="自爆",GhostFire="混沌火球",FireBreathe="吐火",PoisonFog="毒雾"}
            message=T("%s触发了%s。","开光玉佩",names[event.outcome])
            if event.selfDamage>0 then message=message..T(" 生命 −%d。",event.selfDamage) end
            if event.healing>0 then message=message..T(" 生命 +%d。",event.healing) end
            if event.killingIntentChange~=0 then message=message..T(" 杀气 %+.12g。",event.killingIntentChange) end
        elseif event.bloodLoss then
            local lines={}
            for _,side in ipairs({"player","boss"}) do
                if event.bloodLoss[side]>0 then
                    lines[#lines+1]=T("%s因流血损失 %d 点生命。",battle[side].monster.name,event.bloodLoss[side])
                end
            end
            message=table.concat(lines," ")
        elseif event.kind=="drink_hit" or event.kind=="fog_hit" or event.kind=="ground_hit" or event.kind=="bleed_tick" or event.kind=="blood_burst"
            or event.kind=="paralysis_hit" or event.kind=="thunder_hit" then
            message=T("%s受到%s，生命 −%d。",targetName,event.moveName,event.damage)
        elseif event.kind=="shield_interrupted" then
            message=T("盾牌状态改变，%s未能使出。",moveName)
        elseif event.kind=="frost_tick" then
            message=T("%s因冰冻积累损失 %d 点生命。",name,event.damage)
        elseif event.kind=="chaos_burn" then
            message=T("%s造成 %d 点伤害。",T("混沌灼烧"),event.damage)
            if event.killingIntentChange>0 then message=message..T(" %s回复 %.12g 点杀气。","混沌狂戒",event.killingIntentChange) end
        elseif event.kind=="drink_self" then
            message=T("%s受到%s，生命 −%d。",name,T(event.moveName),event.selfDamage)
        elseif event.kind == "item_refill" then
            message = T("%s因击败对手恢复了 1 次本局用量。",event.moveName)
        elseif event.kind == "medicine_tick" then
            local changes = {}
            if event.healing > 0 then changes[#changes + 1] = T("生命 +%d", event.healing) end
            if event.killingIntentChange > 0 then
                changes[#changes + 1] = T("杀气 +%.12g", event.killingIntentChange)
            end
            message = T("%s生效：%s。",event.moveName,I18n.list(changes))
        else
            message=DuelMenu.attackCaption(name,event,targetName,event.damage)
            if event.chain and (event.kind=="attack" or event.kind=="skill") and (event.damage or 0)>0
                and not event.plantedFlower and not event.phaseEnded then
                ordinaryChainCaption=message
            end
        end
        if event.interrupted then message=message..T(" %s的回复已中断。",event.interrupted) end
        if (event.kind=="attack" or event.kind=="skill") and (event.healing or 0)>0 then
            message=message..T(" 生命 +%d。",event.healing)
        end
        if event.bleedTriggered then message=message..T(" %s开始流血。",targetName) end
        if event.bloodMeter and event.bloodMeter>0 then
            local target=event.side=="player" and battle.boss or battle.player
            message=message..T(" 大出血积累 %.0f/%.0f。",event.bloodMeter,target.monster.inflictionMax)
        end
        if event.electrifiedTriggered then
            message=message..T(" %s陷入麻痹。",targetName)
        elseif event.electrifiedMeter then
            local target=event.side=="player" and battle.boss or battle.player
            message=message..T(" 麻痹积累 %.0f/%.0f。",event.electrifiedMeter,target.monster.inflictionMax)
        end
        if (event.pressureDamage or 0)>0 then message=message..T(" 对手杀气 −%.12g。",event.pressureDamage) end
        session.hud:render(battle, nil, "", event.snapshot)
        if event.snapshot then
            print(("[Shakemeng] Event %s/%s dmg=%d snapPlayer=%d/%.12g snapBoss=%d/%.12g pressure=%.12g self=%d cleansed=%s"):format(
                tostring(event.side), tostring(event.kind), event.damage or 0,
                event.snapshot.playerHp, event.snapshot.playerQi,
                event.snapshot.bossHp, event.snapshot.bossQi,event.pressureDamage or 0,event.selfDamage or 0,tostring(event.cleansed==true)))
        end
        -- A chain can replace a pending plain hit. Additional effects keep their own caption.
        local group=message==ordinaryChainCaption and event.chain or nil
        if group and group==previousChain then
            chainHits,chainDamage=chainHits+1,chainDamage+event.damage
            message=DuelMenu.attackCaption(name,event)..T(" %d连击，%s共损失 %d 点生命。",chainHits,targetName,chainDamage)
        else
            previousChain,chainHits,chainDamage=group,1,event.damage or 0
        end
        return DuelMenu.captionReadMs(message),function()
            if activeSession==session and session.scene then session.hud:announce(message) end
        end,group
    end, function()
        if activeSession ~= session then return end
        session.hud.playingRound=nil
        if battle.phaseEnded then
            closeDuel("phase")
        elseif result.winner then
            if session.trainer then
                local function showResult()
                    if activeSession~=session or not session.scene or session.sceneCue=="result" then return end
                    session.sceneCue="result"
                    session.cueAt=session.gameplay:GetRealTimeSeconds(session.world)+2
                    session.scene:showTrainer()
                    session.hud:trainerStage("result")
                    local line=result.winner=="player" and "%s：这场是你赢了。" or "%s：下次再切磋。"
                    session.hud:render(battle,T(line,session.trainerName),"")
                end
                if result.winner~="player" then
                    withdrawDefeated(session,showResult)
                else
                    session.hud:render(battle,T("%s倒下了。",battle.boss.monster.name),"")
                    session.scene:withdrawOpponent(showResult,function(reason) presentationError(session,reason) end)
                end
            else
                closeDuel("completed")
            end
        else
            refreshParticipants(session)
            local function chooseNext()
                if battle.player.hp<=0 then
                    withdrawDefeated(session,function() openCommandPage(session,"replace") end)
                else
                    openCommandPage(session,"root")
                end
            end
            if NativeAction.start(session,UEHelpers.GetPlayer(),UEHelpers.GetPlayerController(),function()
                refreshParticipants(session)
                chooseNext()
            end) then
                session.knownGuards=rememberGuards(session)
            elseif not session.trainer and read(function()
                return session.scene.pc.bCinematicMode==true or skipPromptVisible(session.world)
            end) then
                -- A native sequence can already own the camera at the end of the command.
                session.sameAfterCinematic=true
                closeDuel("phase")
            else chooseNext() end
        end
    end, function(err) presentationError(session,err) end, function(event)
        if activeSession~=session or not session.scene then return end
        local actor=battle[event.side]
        session.hud:announce(DuelMenu.attackCaption(actor.monster.name,event))
    end,battle.phaseEnded)
end
local rootPages = {[1]="battle",[2]="switch",[3]="item",[0]="retreat"}

selectAction = function(number)
    local session = activeSession
    if not session or not session.hud or session.busy then return end
    local page = session.page

    local child = page=="root" and rootPages[number]
    if number==0 and (page=="lead" or page=="replace") then child="retreat" end
    if child then
        if child=="item" then session.itemPage=1 end
        local focused=session.hud.slots[session.hud.focusRow]
        session.returnPage=page
        session.returnCommand=number~=0 and number or (focused and focused.command)
        session.page=child
        renderMenu(session)
        return
    end
    if number==0 and (page=="battle" or page=="switch" or page=="item" or page=="retreat") then
        session.page=session.returnPage or "root"
        local command=session.returnCommand
        session.returnPage,session.returnCommand=nil,nil
        renderMenu(session,nil,command)
        return
    end

    if page == "battle" then
        -- 1 = 普通攻击；2…1+技能数 = 技能；下一个数字 = 返回
        local monster = session.battle.player.monster
        if number == 1 then playAction(session, "attack"); return end
        if number >= 2 and number <= 1 + #monster.skills then
            playAction(session, "skill", number - 1)
            return
        end
        return
    end

    if page == "lead" or page == "replace" then
        local index = session.battle.indexByPosition[number]
        if not index or not session.battle:selectPlayer(index) then
            renderMenu(session, "请选择存活的队员。")
            return
        end
        print(("[Shakemeng] Party selection id=%d reason=%s slot=%d round=%d"):format(
            session.id, page, number, session.battle.round))
        session.busy=true
        session.hud:trainerStage("sendOut")
        session.hud:render(session.battle,T("魂：上吧，%s！",session.battle.player.monster.name),"")
        session.scene:sendPlayer(index,function() openCommandPage(session,"root") end,
            function(reason) presentationError(session,reason) end)
        return
    end

    if page == "switch" then
        local index = session.battle.indexByPosition[number]
        if index then playAction(session, "switch", index) else renderMenu(session, "该出战格为空。") end
    elseif page == "item" then
        local first,last,current,pages=Medicine.page(#session.battle.items,session.itemPage)
        if (number==4 and current>1) or (number==5 and current<pages) then
            session.itemPage=current+(number==4 and -1 or 1)
            renderMenu(session,nil,Medicine.initialCommand(session.battle.items,session.itemPage))
        elseif number>=1 and first+number-1<=last then
            playAction(session,"item",first+number-1)
        end
    elseif page == "retreat" and number == 1 then
        closeDuel("retreat")
    end
end

local function retryResume()
    local pending = pendingResume
    if pending and activeSession == pending.session then
        local reason = pending.session.world:IsValid() and pending.reason or "world_change"
        closeDuel(reason,pending.nativeDeath)
    end
end

local bindings = {
    -- 0：菜单里是「撤退 / 返回」；没有会话时才退回原来的恢复功能
    { key = Key.ZERO, callback = function()
        if Notice.input(0) then return end
        if pendingResume then
            retryResume()
        elseif activeSession and activeSession.hud then
            selectAction(0)
        end
    end },
}
for index, key in ipairs({ Key.ONE, Key.TWO, Key.THREE, Key.FOUR, Key.FIVE, Key.SIX }) do
    local number = index
    bindings[#bindings + 1] = { key = key, callback = function()
        if not Notice.input(number) then selectAction(number) end
    end }
end

local function registerDuelKey(key,callback)
    RegisterKeyBind(key, function()
        ExecuteInGameThread(function()
            local ok, failure = pcall(function()
                local s = activeSession
                if s and s.hud and not pendingResume and s.hud:syncSettings(s,s.gameplay:GetRealTimeSeconds(s.world),true) then return end
                callback()
            end)
            if not ok then
                print("[Shakemeng] Duel error: " .. tostring(failure))
                pcall(closeDuel, "interrupted")
            end
        end, EGameThreadMethod.EngineTick)
    end)
end
for _, binding in ipairs(bindings) do
    if IsKeyBindRegistered(binding.key) then
        print("[Shakemeng] Duel shortcut already in use: "..tostring(binding.key))
    else
        registerDuelKey(binding.key,binding.callback)
    end
end
local sealChecked, candidatePawn, captureRevision
local function resetSealCheck()
    CameraFade.clear()
    releasePhaseGuard()
    if activeSession then closeDuel("world_change") end
    Equipment.clear()
    sealChecked, candidatePawn, captureRevision = false, nil, nil
    checkStoryReward = true
    pendingReward = nil
    queuedBoss,enteredBoss,phaseCarry=nil,nil,nil
    worldReward = nil
    Executions.clear()
    Trainers.clear()
    Trainers.setWorld(nil)
    Notice.close()
end
RegisterLoadMapPreHook(resetSealCheck)
pcall(RegisterHook, "/Script/ProjectPBZ.PBZGameInstance:LoadGame", resetSealCheck)
local function settleStoryCheckpoint()
    local def, ready, more = NativeRoster.storyRewardStatus(BossRewards.pendingStoryFight, liveStoryReward)
    if def and not ready then return end
    if def then
        local saved = NativeRoster.update(BossRewards.recruit, def, def.name, Roster, generatedMoves)
        if not saved then return end
        print("[Shakemeng] Settled story checkpoint " .. def.key)
    end
    checkStoryReward = more == true
    if pendingReward and pendingReward.storyCheckpoint and (not def or pendingReward.def == def) then pendingReward = nil end
end

local function checkLoadedProgress()
    if pendingReward then
        if pendingReward.storyCheckpoint then settleStoryCheckpoint() else watchReward(pendingReward) end
        return
    end
    if (sealChecked and captureRevision==NativeRoster.revision and not checkStoryReward) or activeSession or pendingResume or Notice.isOpen() then return end
    local pawn = UEHelpers.GetPlayer()
    if not pawn or not pawn:IsValid() or not pawn:IsPlayerControlled() then return end
    local world = pawn:GetWorld()
    if not objectName(world):find("/Game/Maps/", 1, true) then return end
    Trainers.setWorld(world)
    local controller = UEHelpers.GetPlayerController()
    if not controller or not controller:IsValid() or controller:IsMoveInputIgnored() then return end
    local hp = attributeNumber(pawn:GetPropertyValue("AttributeSetBase"), "Health")
    if not hp or hp <= 0 then return end
    if candidatePawn ~= pawn:GetAddress() then
        local changed, reason = NativeRoster.update(BossRewards.discardPrologueCheckpoints)
        -- No rows to remove is a successful check. A temporarily unavailable
        -- save or an unverified write must be checked again on the next poll.
        if changed or reason==nil then candidatePawn = pawn:GetAddress() end
        return
    end
    if checkStoryReward then settleStoryCheckpoint() end
    if not sealChecked then
        sealChecked = Notice.open(pawn, controller, true) == true
    elseif captureRevision~=NativeRoster.revision and not nativeCinematic(world,controller) and not nativeBossMenuOpen(world) then
        if Notice.open(pawn,controller,"capture") then captureRevision=NativeRoster.revision end
    end
end
local function pollLoadedProgress()
    Notice.retryClose()
    if pendingResume then
        local ok,err=pcall(retryResume)
        if not ok then print("[Shakemeng] Duel cleanup retry failed: "..tostring(err)) end
        return
    end
    if not pendingReward and sealChecked and captureRevision==NativeRoster.revision and not checkStoryReward then return end
    local ok, err = pcall(checkLoadedProgress)
    if not ok then print("[Shakemeng] Seal check error: " .. tostring(err)) end
end
if LoopInGameThreadWithDelay then
    LoopInGameThreadWithDelay(1500, pollLoadedProgress)
else
    LoopAsync(1500, function()
        if Notice.isOpen() or pendingResume or pendingReward or not sealChecked or captureRevision~=NativeRoster.revision or checkStoryReward then
            ExecuteInGameThread(pollLoadedProgress, EGameThreadMethod.EngineTick)
        end
        return false
    end)
end
if not IsKeyBindRegistered(Key.F7) then
    RegisterKeyBind(Key.F7, function()
        ExecuteInGameThread(importLegacyRoster, EGameThreadMethod.EngineTick)
    end)
end
CameraFade.start()
Executions.start(NativeAction.suppressGround)
Equipment.start()
Trainers.start(function() return activeSession or pendingResume or rewardBlocksCombat() or Notice.isOpen() end,
    function(trainer,partner,trainerName)
        local ok, err = pcall(startDuel,trainer,partner,nil,nil,trainerName)
        if not ok then
            print("[Shakemeng] NPC entry failed: "..tostring(err))
            closeDuel("interrupted")
        end
    end, CameraFade.isCovering, function(player)
        local world, pc = player:GetWorld(), UEHelpers.GetPlayerController()
        return player:IsPlayerControlled() and pc and pc:IsValid()
            and (attributeNumber(player:GetPropertyValue("AttributeSetBase"), "Health") or 0) > 0
            and not StaticFindObject("/Script/Engine.Default__GameplayStatics"):IsGamePaused(world)
            and not CameraFade.isCovering(pc) and not nativeCinematic(world,pc) and not nativeBossMenuOpen(world)
    end, skipPromptVisible, nativeBossMenuOpen)
local function pollBossEntry()
    if activeSession or pendingResume or Notice.isOpen() or rewardBlocksCombat() or not (queuedBoss or phaseCarry) then return end
    local p,pc=UEHelpers.GetPlayer(),UEHelpers.GetPlayerController()
    if not p or not p:IsValid() or not pc or not pc:IsValid() then return end
    local world=p:GetWorld()
    if not world or not world:IsValid() then return end
    if phaseCarry and (phaseCarry.playerAddress~=p:GetAddress() or phaseCarry.world~=world:GetAddress()) then
        phaseCarry,enteredBoss=nil,nil
        releasePhaseGuard()
    end
    local hp=attributeNumber(p:GetPropertyValue("AttributeSetBase"),"Health")
    if hp and hp<=0 then queuedBoss,enteredBoss,phaseCarry=nil,nil,nil; return end
    local cinematic=nativeCinematic(world,pc)
    if queuedBoss and cinematic then queuedBoss.sawIntro=true end
    if not hp or not p:IsPlayerControlled() then return end
    if CameraFade.isCovering(pc) or cinematic or nativeBossMenuOpen(world) or
        StaticFindObject("/Script/Engine.Default__GameplayStatics"):IsGamePaused(world) then
        if phaseCarry then phaseCarry.ready=nil end
        if queuedBoss then queuedBoss.ready=nil end
        return
    end
    local carry=phaseCarry
    local target=findBattleTarget(world,carry and carry.group,carry and carry.memberTurns,carry and carry.guards)
    if not target then
        if carry and carry.guards then phaseCarry=nil;releasePhaseGuard() end
        if queuedBoss then queuedBoss.ready=nil end
        if phaseCarry then phaseCarry.ready=nil end
        return
    end
    local request=queuedBoss
    local sameActor=carry and sameBoss(carry.source,target.boss)
    if carry and carry.finishStrike then
        if not sameActor then phaseCarry=nil; releasePhaseGuard(); return end
        local boss=target.boss
        local ability=boss.AbilitySystemComponent
        if not ability:IsValid() or ability:HasMatchingGameplayTag({TagName=FName(carry.def.finishBlockedTag)}) then return end
        local amount=carry.finishStrike
        carry.finishStrike=nil
        local dead,after=defeatBoss(p,boss,amount)
        print(("[Shakemeng] Original serpent finisher hit: dead=%s hp=%s"):format(tostring(dead),tostring(after)))
        if dead==nil then
            -- A refused damage prediction leaves the original lock in place.
            -- Return control to the party so the player can retry or retreat.
            carry.sameAfterCinematic=true
        elseif not dead and type(after)=="number" then
            local maximum=attributeNumber(boss:GetPropertyValue("AttributeSetBase"),"Health_Max")
            if maximum and after>=maximum*carry.def.finishFraction then carry.sameAfterCinematic=true end
        end
        return
    end
    if sameActor then
        -- A group member can also hit its own phase lock before changing form.
        if playingPhaseMontage(target.boss,carry.def) then carry.ready=nil; return end
        local floor=attributeNumber(target.boss:GetPropertyValue("AttributeSetBase"),"Health_Min") or 0
        if not Encounter.canResumeSameActor(carry,floor,target.groupLeader) then return end
    end
    if carry and carry.remainingBars then
        if not Encounter.matchesRemaining(carry.remainingBars,target.groupLeader or target.boss) then
            if sameBoss(queuedBoss,target.boss) and not sameBoss(carry.source,target.boss) then
                phaseCarry,enteredBoss=nil,nil
            end
            return
        end
        request=carry
    elseif carry and (carry.group or carry.guards) then
        request=carry
    elseif target.summoner and (not carry or sameBoss(carry.summoner,target.summoner)) then
        -- His summons can take turns while he is locked. After they fall the
        -- original fifth phase refills him before releasing that same lock.
        if carry and carry.summoner.floor and sameBoss(carry.summoner,target.boss) then
            local floor=attributeNumber(target.boss:GetPropertyValue("AttributeSetBase"),"Health_Min")
            if not floor or floor>=carry.summoner.floor then return end
            carry.summoner.floor=nil
        end
        request=carry or request
    elseif sameActor or carry and sameBoss(carry.interludeHost,target.boss) then
        request=carry
    else
        if not (sameBoss(request,target.boss) or sameBoss(request,target.groupLeader)) or sameBoss(enteredBoss,target.boss) then return end
        if carry then
            local def,stage=originalEncounter(target.boss)
            if carry.world~=world:GetAddress() or not def or def~=carry.def or (stage~="final" and not def.interlude) then
                carry,phaseCarry=nil,nil
            end
        end
    end
    if not request.ready then request.ready=true; return end
    target.sawIntro=request.sawIntro
    -- A contact and its spike counter can exhaust the party on the very
    -- hit that unlocks a native phase. Let the cinematic finish normally.
    if carry and not carry.battle:hasLivingPartner() then
        enteredBoss=bossRecord(target.boss)
        queuedBoss,phaseCarry=nil,nil
        releasePhaseGuard()
        print("[Shakemeng] Party defeated at phase handoff; original combat resumed")
        return
    end
    startDuel(nil,nil,target,carry)
end
local function tickBossEntry()
    NativeAction.retry()
    if phaseGuard then
        local guard=phaseGuard
        local ended=not phaseCarry or not guard.world:IsValid()
        if not ended and guard.lock then
            local asc=guard.boss:IsValid() and guard.boss.AbilitySystemComponent
            ended=not asc or not asc:IsValid() or not guard.lock:IsValid()
                or asc:GetGameplayEffectCount(guard.lock,nil,false)==0
                or not asc:HasMatchingGameplayTag({TagName=FName("AI.State.Combat")})
        elseif not ended then
            ended=guard.gameplay:GetTimeSeconds(guard.world)>=guard.expires
        end
        if ended then releasePhaseGuard() end
    end
    local ok,err=pcall(pollBossEntry)
    if not ok then
        queuedBoss,phaseCarry=nil,nil
        print("[Shakemeng] Original boss entry failed: "..tostring(err))
        if activeSession and not activeSession.trainer then closeDuel("interrupted") end
    end
end
if LoopInGameThreadWithDelay then
    LoopInGameThreadWithDelay(250,tickBossEntry)
else
    LoopAsync(250,function()
        if queuedBoss or phaseCarry or phaseGuard then ExecuteInGameThread(tickBossEntry,EGameThreadMethod.EngineTick) end
        return false
    end)
end
pcall(RegisterHook,"/Script/ProjectPBZ.PBZHUDLayout:UnRegisterBossHPBar",function(_,target)
    local boss=target:get()
    if sameBoss(queuedBoss,boss) then queuedBoss=nil end
    if not activeSession and not phaseCarry and sameBoss(enteredBoss,boss) then enteredBoss=nil end
end)
pcall(RegisterHook, "/Script/ProjectPBZ.PBZHUDLayout:RegisterBossHPBar", function(_, target)
    local r = pendingReward
    local boss = target:get()
    if not boss or not boss:IsValid() then return end
    if BossRewards.usesCarriageCombat(objectName(boss:GetWorld()), boss:GetClass():GetFName():ToString()) then
        queuedBoss, enteredBoss, phaseCarry = nil, nil, nil
        return
    end
    if not sameBoss(enteredBoss,boss) and not sameBoss(queuedBoss,boss) then queuedBoss=bossRecord(boss) end
    local def, phase = originalEncounter(boss)
    if r and r.storyCheckpoint and boss and boss:IsValid()
        and (r.bossAddress ~= boss:GetAddress() or r.bossId ~= objectName(boss)) then
        -- The previous encounter is already in the save's pending reward list.
        pendingReward, r = nil, nil
    end
    if not r and phase == "final" and (not worldReward or worldReward.bossId ~= objectName(boss)
                or worldReward.bossAddress ~= boss:GetAddress()) then
            worldReward = rewardReceipt(boss, UEHelpers.GetPlayer(), "world", def.name, true)
    end
end)
pcall(RegisterHook, "/Script/ProjectPBZ.PBZCodexSubsystem:OnCodexTrackedEnemyDied", function(_, target)
    local session=activeSession
    if session and session.group then pcall(Encounter.recordGroupDeath,session.group,target:get()) end
    if pendingReward then return end
    local ok, err = pcall(function()
        local boss = target:get()
        local def, phase = originalEncounter(boss)
        if not BossRewards.canRecruit(def) or phase ~= "final" then return end
        local hp = attributeNumber(boss:GetPropertyValue("AttributeSetBase"), "Health")
        if not hp or hp > 0 then return end
        local player = UEHelpers.GetPlayer()
        local receipt = worldReward
        if receipt and receipt.bossId == objectName(boss) and receipt.bossAddress == boss:GetAddress()
            and receipt.worldId == boss:GetWorld():GetAddress() and player and player:IsValid()
            and receipt.playerAddress == player:GetAddress() then
            worldReward = nil
        else
            receipt = rewardReceipt(boss, player, "world", def.name, false)
        end
        if receipt then pendingReward = receipt; watchReward(receipt) end
    end)
    if not ok then print("[Shakemeng] Boss death observation failed: " .. tostring(err)) end
end)
print("[Shakemeng] Duel prototype v0.205 registered (trainer battles)")

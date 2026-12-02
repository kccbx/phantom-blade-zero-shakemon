local Accessories={}

-- Percentages from the corresponding DT_Accessory description at each refinement.
-- The first entry is the unrefined item. Only occupied original slots contribute.
local profiles={
    AC_Loot={"dustBonus",10,20},
    AC_Health={"health",15,25},AC_Shachi={"qi",15,25},
    AC_Attack={"damage",5,10},AC_ShachiAttack={"pressure",5,10},
    AC_Double={"dualWeaponDamage",10,18},AC_Tang={"singleWeaponDamage",10,18},
    AC_Long={"twoHandedWeaponDamage",10,18},
    AC_Elemental={"elemental",20,30},AC_Ignite={"fireDamage",20,30},
    AC_AnimMovement={"motionFan",40,60},
    AC_BreakRecover={"breakTimeCut",15,30}, AC_ShachiCool={"qiDelayCut",50,90},
    AC_ResistFire={"fireResist",50,80},AC_ResistThunder={"thunderResist",50,80},
    AC_ResistIce={"iceResist",50,80},AC_Frost={"frostAmplification",30,50},
    AC_ResistBleed={"bleedResist",50,80},
    AC_ShachiRegen={"qiRecoveryRate",15,30},
    AC_PoisonRegen={"nonMeatBleed",50,70},
    AC_ResistPoison={"poisonResist",50,80},AC_ResistRanged={"rangedResist",20,30},
    AC_BreakShield={"spikeResist",30,60},AC_Drink={"healing",20,30},
    AC_DrinkCost={"freeMedicine",8,15},AC_BreakRegen={"breakHeal",10,20},
    AC_BreakAttack={"brokenDamage",7,15},AC_ResistNonBreak={"unbrokenResist",15,20},
    AC_BigHit={"chargedHit",25,35},
    AC_HeavyAttackDamage={"spentComboDamage",15,25},AC_HeavyAttackShachi={"heavyComboPressure",8,15},
    AC_HeavyAttackCost={"comboCostCut",15,30},
    AC_LowHealth={"lowHealthDamage",25,40},AC_LowShachi={"lowQiDamage",20,30},
    AC_HealthResistance={"healthyResist",20,30,40},
    AC_Rider={"mountedDamage",25,40},AC_ActHit={"attackingBonus",7,15},AC_Ranged={"distanceDamage",15,25},
    AC_Deflect={"guardPressureResist",20,30},
    AC_Bleed={"nearbyBleed",10,20},AC_Chaos={"chaosRegen",50,75,100},
    AC_Combo={"comboDamage",15,25,35},
    AC_Execution={"executionPerStack",5,10}, AC_Counter={"perfectGuardBonus",20,30},
    AC_SwitchEndure={"weaponSwitchResist",25,40},
}

-- The original Stand.Break tag and full stance recovery were observed together
-- on these variants. The added duration is relative to the common base.
local breakBaseSeconds=21.5
local breakModifiers={
    BP_Monster_ArrowMan_Bow_C=0,
    BP_Monster_BaiheDisciple_Knife_C=0,
    BP_Monster_Bandit_Sword_Fire_C=0,
    BP_Monster_Bandit_Sword_Rider_C=0,
    BP_Monster_Bandit_Sword_ShieldBroken_C=0,
    BP_Monster_DaTouWaWa_WaWaWa_Ice_C=0,
    BP_Monster_EMei_EMeiCi_C=0,
    BP_Monster_EMei_Sword_NPC_C=0,
    BP_Monster_EMei_Sword_DouLi_C=0,
    BP_Monster_EMei_Sword_Ice_C=0,
    BP_Monster_FeiZei_Normal_C=0,
    BP_Monster_FemaleThug_Dart_C=0,
    BP_Monster_FemaleThug_Fuhuai_C=0,
    BP_Monster_FemaleThug_Hoe_C=0,
    BP_Monster_FemaleThug_Molotov_C=0,
    BP_Monster_FemaleThug_TwinHoe_C=0,
    BP_Monster_GuiChai_Black_TwinBlade_C=0,
    BP_Monster_HuaShan_Normal_White_C=0,
    BP_Monster_HuoTongRen_Fist_C=0,
    BP_Monster_MaleThug_Axe_Corrupted_C=0,
    BP_Monster_MaleThug_Club_Yellow_C=0,
    BP_Monster_MaleThug_Spear_Blue_C=0,
    BP_Monster_MaleThug_Sword_Blue_C=0,
    BP_Monster_MaleThug_Throw_Molotov_Corrupted_C=0,
    BP_Monster_MaleThug_Throw_Rock_Blue_C=0,
    BP_Monster_MaleThug_TwinAxe_C=0,
    BP_Monster_RenTuZi_C=0,
    BP_Monster_RenTuZi_Ice_C=0,
    BP_Monster_SpearMan_Spear_White_C=0.2,
}

-- These variants accept ordinary stance damage only after losing their shield.
local shieldedStance={
    BP_Monster_MaleThug_BigShield_C=true,
    BP_Monster_MaleThug_Club_Yellow_Shield_C=true,
    BP_Monster_MaleThug_Sword_Blue_Shield_C=true,
    BP_Monster_Bandit_Sword_C=true,
}

local goldenArmor={
    BP_Monster_HuoJinRen_Fist_C=true,
    BP_Monster_HuoJinRen_JiuHuanDao_C=true,
    BP_Monster_HuoJinRen_TongGun_C=true,
}

-- Their original actor configs grant CharacterState.Stand.NoShachi.
Accessories.noStanceBreak={
    BP_Monster_Dog_C=true,
    BP_Monster_IllnessCrow_Claw_C=true,
    BP_Monster_Vessel_Child_C=true,
}

local variantBreakBase={
    BP_Monster_EMei_Sword_JianZhen_C=19,
    BP_Monster_EMei_Sword_Top_C=19,
    BP_Monster_MoTian_LongZhu_02_C=19,
}

function Accessories.breakSeconds(class)
    local base=variantBreakBase[class]
    if base then return base,false,false,base end
    if goldenArmor[class] then return 18.2,false,true end
    if shieldedStance[class] then return breakBaseSeconds,true end
    local modifier=breakModifiers[class]
    if modifier then return breakBaseSeconds*(1+modifier) end
end

-- UE FName equality ignores case. The live array and the last saved snapshot
-- can use different display capitalization for the same accessory.
local canonical={ac_timerendure="AC_TimerEndure",ac_breakdrink="AC_BreakDrink",ac_randomdrink="AC_RandomDrink"}
for id in pairs(profiles) do canonical[id:lower()]=id end

function Accessories.fromSlots(ids,levels,activeRank)
    local result,seen={},{}
    local refinements={}
    for id,level in pairs(levels) do refinements[id:lower()]=level end
    for _,slot in ipairs(ids) do
        local key=slot:lower()
        local id=canonical[key]
        local p=profiles[id]
        -- A newly obtained and immediately equipped item can reach the live
        -- equipment array before its first save snapshot. It starts unrefined.
        local level=refinements[key] or 0
        if id and activeRank then
            for rank=id=="AC_RandomDrink" and 3 or p and #p-1 or 2,1,-1 do
                if activeRank(id,rank) then level=rank-1;break end
            end
        end
        if id=="AC_TimerEndure" then result.endureSeconds=level>0 and 6 or 10 end
        if id=="AC_BreakDrink" then result.breakDrinkSeconds=level>0 and 4 or 3 end
        if id=="AC_RandomDrink" then result.drinkCharmRank=math.min(3,level+1) end
        if id=="AC_BreakShield" then result.shieldDamage=level>0 and 1 or .5 end
        if p and not seen[id] and type(level)=="number" and level>=0 then
            local percent=p[math.min(#p,level+2)]
            if percent then result[p[1]]=percent/100 end
            seen[id]=true
        end
    end
    return result
end

-- Soul owns these effects. Their deadlines follow the party across switches.
local function nativeDamageWindow(asc,world,duelTime,name,previous,bonus,maxStacks)
    local effect=StaticFindObject("/PBZCombatAsset/Prototypes/GameplayEffects/Accessories/New/"..name.."."..name.."_C")
    if not effect or not effect:IsValid() or asc:GetGameplayEffectCount(effect,nil,true)==0 then
        return
    end
    local definition=effect:GetCDO():GetAddress()
    local nativeEnd,stacks,duration
    asc.ActiveGameplayEffects.GameplayEffects_Internal:ForEach(function(_,row)
        local entry=row:get()
        local spec=entry.Spec
        if not entry.bIsInhibited and spec.Def:IsValid() and spec.Def:GetAddress()==definition then
            duration=spec.duration
            nativeEnd,stacks=entry.StartWorldTime+duration,spec.StackCount
            return true
        end
    end)
    if not nativeEnd then return end
    local clock=StaticFindObject("/Script/Engine.Default__GameplayStatics")
    local expires=duelTime+math.max(0,math.min(duration,nativeEnd-clock:GetTimeSeconds(world)))
    if previous and math.abs(previous.nativeEnd-nativeEnd)<.001 then
        -- In an NPC duel native world time can stand still for several turns.
        expires=math.min(expires,previous.expires)
    end
    return {bonus=bonus*math.min(stacks,maxStacks),expires=expires,nativeEnd=nativeEnd}
end

function Accessories.refreshExecution(gear,asc,world,duelTime)
    local perStack=gear.executionPerStack
    local name=perStack==.1 and "GE_Accessory_Execution_Effect_Lv2" or "GE_Accessory_Execution_Effect"
    gear.executionWindow=nativeDamageWindow(asc,world,duelTime,name,gear.executionWindow,perStack,perStack==.1 and 3 or 2)
end

function Accessories.refreshDamageWindows(gear,asc,world,duelTime)
    if gear.weaponSwitchResist then
        local name=gear.weaponSwitchResist==.4 and "GE_Accessory_SwitchEndure_Endure_Lv2" or "GE_Accessory_SwitchEndure_Endure_Lv1"
        gear.weaponSwitchWindow=nativeDamageWindow(asc,world,duelTime,name,gear.weaponSwitchWindow,gear.weaponSwitchResist,1)
    end
    if gear.executionPerStack then Accessories.refreshExecution(gear,asc,world,duelTime) end
    if gear.perfectGuardBonus then
        local name=gear.perfectGuardBonus==.3 and "GE_Accessory_Counter_Effect_Lv2" or "GE_Accessory_Counter_Effect"
        gear.perfectGuardWindow=nativeDamageWindow(asc,world,duelTime,name,gear.perfectGuardWindow,gear.perfectGuardBonus,1)
    end
end

-- Entries follow the arrays on the three original RandomDrink abilities.
-- Each ticket represents one unit out of the original total weight.
local drinkDraws={
    {total=400,{"FireBreathe",100},{"PoisonFog",200},{"GhostFire",300},{"FullRegen",400}},
    {total=500,{"FireBreathe",150},{"GhostFire",250},{"PoisonFog",350},{"FullRegen",400},{"Shockwave",500}},
    {total=500,{"FireBreathe",100},{"GhostFire",200},{"FullRegen",300},{"Shockwave",400},{"PoisonFog",500}},
}

function Accessories.drawDrink(rank,random)
    local draw=assert(drinkDraws[rank],"Unknown drink charm rank")
    local ticket=(random or math.random)(draw.total)
    assert(ticket>=1 and ticket<=draw.total and ticket%1==0,"Invalid drink charm ticket")
    for _,entry in ipairs(draw) do
        if ticket<=entry[2] then return entry[1] end
    end
end

-- Only two original effects modify the bearer's vitals directly. The others
-- apply hits or status effects, which must settle on their own targets.
function Accessories.drinkVitals(fighter,rank,outcome)
    local share
    if outcome=="FullRegen" then
        fighter.hp=fighter.monster.maxHp
        share=rank==1 and .5 or 1
    elseif outcome=="Shockwave" then
        assert(rank==2 or rank==3)
        share=rank==2 and -.5 or -.3
        fighter.hp=math.max(0,fighter.hp-math.floor(-share*fighter.monster.maxHp+.5))
    else
        return
    end
    local maximum=fighter.monster.maxKillingIntent
    local units=math.floor(math.abs(share)*maximum+.5)
    fighter.killingIntent=math.min(maximum,math.max(0,fighter.killingIntent+(share>0 and units or -units)))
    if fighter.killingIntent>0 then fighter.broken,fighter.breakRecovery=nil,nil end
    if fighter.killingIntent==0 then fighter.pressureRemainder=0 end
    if outcome=="Shockwave" then
        return {name="自爆",mult=3,pressure=5,radius=800}
    end
end

-- Original loot rows, quest grants and merchant stock are indexed in docs/early-accessories.md.
local earlyBattleItems={
    AC_Attack=true, AC_BreakAttack=true, AC_Drink=true, AC_Deflect=true, AC_HeavyAttackCost=true,
    AC_ResistNonBreak=true, AC_ActHit=true, AC_HealthResistance=true, AC_Rider=true,
    AC_BreakShield=true, AC_ResistPoison=true, AC_HeavyAttackShachi=true, AC_BreakDrink=true,
    AC_Tang=true, AC_Double=true, AC_Long=true,
}

function Accessories.equipped(backpack,levels,asc)
    local ids,unsupported={},{}
    local slot=0
    backpack.AssemblyAccessory:ForEach(function(_,value)
        slot=slot+1
        local key=value:get():ToString():lower()
        local id=canonical[key]
        if earlyBattleItems[id] then
            ids[#ids+1]=id
        elseif key~="" and key~="none" then
            unsupported[#unsupported+1]=tostring(slot)
        end
    end)
    local hasEffects=asc and asc:IsValid()
    local function count(folder,name)
        local path="/PBZCombatAsset/Prototypes/GameplayEffects/Accessories/"..folder.."/"..name.."."..name.."_C"
        local effect=StaticFindObject(path)
        if effect and effect:IsValid() then return asc:GetGameplayEffectCount(effect,nil,true) end
        return 0
    end
    local gear=Accessories.fromSlots(ids,levels,hasEffects and function(id,rank)
        return count("New","GE_Accessory_"..id:sub(4).."_Lv"..rank)>0
    end)
    if #unsupported>0 then
        gear.unsupportedSlots=table.concat(unsupported,", ")
        -- Aggregate awakening effects cannot identify their source in a mixed loadout.
        return gear
    end
    if not hasEffects or #ids==0 then return gear end
    return Accessories.highCycle(gear,function(kind,rank)
        return count("HighCycle","GE_Accessory_HighCycle_"..kind.."_"..rank)
    end)
end

-- The game installs one of six ranked effects for each awakened accessory.
-- Reading the active effects also follows unequips, duplicated ranks across
-- different items and refinements made since the last autosave.
function Accessories.highCycle(gear,count)
    local damage,qi,taken=0,0,1
    for rank=1,6 do
        damage=damage+count("Attack",rank)*.03*rank
        qi=qi+count("Support",rank)*.05*rank
        taken=taken*(1-.03*rank)^count("Survival",rank)
    end
    if damage>0 then gear.damage=(gear.damage or 0)+damage end
    if qi>0 then gear.qi=(gear.qi or 0)+qi end
    if taken<1 then gear.taken=taken end
    return gear
end

function Accessories.apply(monster,gear)
    monster.gear=gear
    if monster.breakSeconds and gear.breakTimeCut then
        local base=monster.breakBaseSeconds or (monster.goldenArmor and 18.2 or breakBaseSeconds)
        monster.breakSeconds=monster.breakSeconds-base*gear.breakTimeCut
    end
    local hp=1+(gear.health or 0)
    local qi=1+(gear.qi or 0)
    monster.maxHp=math.floor(monster.maxHp*hp+.5)
    monster.maxKillingIntent=math.floor(monster.maxKillingIntent*qi+.5)
    if monster.nativeQi then monster.nativeQi=monster.nativeQi*qi end
    if gear.comboCostCut then
        for _,move in ipairs(monster.skills) do
            if move.heavyCombo and move.cost>0 then
                move.cost=math.floor(move.cost*(1-gear.comboCostCut)*100+.5)/100
            end
        end
    end
    return monster
end

return Accessories

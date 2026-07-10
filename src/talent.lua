module('talent', package.seeall)

require 'class'
require 'util'

Talent = class.Object:subclass {
   id = '',
   branch = 'general',
   level = 1,
   name = '',
   descr = '',
}

util.addRegister(Talent)

branches = {'warrior', 'mage', 'archer', 'thief'}

branchNames = {
   warrior = 'Warrior',
   mage    = 'Mage',
   archer  = 'Archer',
   thief   = 'Thief',
   general = 'General',
}

list = {}
byBranch = {warrior = {}, mage = {}, archer = {}, thief = {}, general = {}}

local function registerTalent(t)
   table.insert(list, t)
   table.insert(byBranch[t.branch], t)
end

Vitality = Talent:subclass {
   id = 'vitality',
   branch = 'general',
   level = 1,
   name = 'Vitality',
   descr = 'Increases your maximum HP by 5.',
   onLearn = function(p)
      p.bonusMaxHp = (p.bonusMaxHp or 0) + 5
      p.maxHp = p.maxHp + 5
      p.hp = p.hp + 5
   end,
}
registerTalent(Vitality)

Resilience = Talent:subclass {
   id = 'resilience',
   branch = 'general',
   level = 2,
   name = 'Resilience',
   descr = 'Increases your armor by 1.',
   onLearn = function(p)
      p.armor = p.armor + 1
   end,
}
registerTalent(Resilience)

Swiftness = Talent:subclass {
   id = 'swiftness',
   branch = 'general',
   level = 3,
   name = 'Swiftness',
   descr = 'Increases your speed by 1.',
   onLearn = function(p)
      p.speed = p.speed + 1
   end,
}
registerTalent(Swiftness)

QuickRecovery = Talent:subclass {
   id = 'quickRecovery',
   branch = 'general',
   level = 4,
   name = 'Quick Recovery',
   descr = 'Improves your HP regeneration rate by 10%.',
   onLearn = function(p)
      p.regen = math.floor(p.regen * 0.9)
   end,
}
registerTalent(QuickRecovery)

Scholar = Talent:subclass {
   id = 'scholar',
   branch = 'general',
   level = 5,
   name = 'Scholar',
   descr = 'Increases experience gained from kills by 10%.',
   onLearn = function(p) end,
}
registerTalent(Scholar)

Hardy = Talent:subclass {
   id = 'hardy',
   branch = 'general',
   level = 6,
   name = 'Hardy',
   descr = 'Increases your maximum HP by 8.',
   onLearn = function(p)
      p.bonusMaxHp = (p.bonusMaxHp or 0) + 8
      p.maxHp = p.maxHp + 8
      p.hp = p.hp + 8
   end,
}
registerTalent(Hardy)

Focus = Talent:subclass {
   id = 'focus',
   branch = 'general',
   level = 7,
   name = 'Focus',
   descr = 'Increases your attack damage bonus by 1.',
   onLearn = function(p)
      p.talentAttackBonus = (p.talentAttackBonus or 0) + 1
   end,
}
registerTalent(Focus)

WeaponMastery = Talent:subclass {
   id = 'weaponMastery',
   branch = 'warrior',
   level = 1,
   name = 'Weapon Mastery',
   descr = 'Increases your attack damage bonus by 1.',
   onLearn = function(p)
      p.talentAttackBonus = (p.talentAttackBonus or 0) + 1
   end,
}
registerTalent(WeaponMastery)

Toughness = Talent:subclass {
   id = 'toughness',
   branch = 'warrior',
   level = 2,
   name = 'Toughness',
   descr = 'Increases your armor by 1.',
   onLearn = function(p)
      p.armor = p.armor + 1
   end,
}
registerTalent(Toughness)

HeavyArmorTraining = Talent:subclass {
   id = 'heavyArmorTraining',
   branch = 'warrior',
   level = 3,
   name = 'Heavy Armor Training',
   descr = 'Increases your armor by 1.',
   onLearn = function(p)
      p.armor = p.armor + 1
   end,
}
registerTalent(HeavyArmorTraining)

IronGrip = Talent:subclass {
   id = 'ironGrip',
   branch = 'warrior',
   level = 4,
   name = 'Iron Grip',
   descr = 'Increases your attack damage bonus by 1.',
   onLearn = function(p)
      p.talentAttackBonus = (p.talentAttackBonus or 0) + 1
   end,
}
registerTalent(IronGrip)

SecondWind = Talent:subclass {
   id = 'secondWind',
   branch = 'warrior',
   level = 5,
   name = 'Second Wind',
   descr = 'Improves your HP regeneration rate by 15%.',
   onLearn = function(p)
      p.regen = math.floor(p.regen * 0.85)
   end,
}
registerTalent(SecondWind)

Unbreakable = Talent:subclass {
   id = 'unbreakable',
   branch = 'warrior',
   level = 6,
   name = 'Unbreakable',
   descr = 'Increases your maximum HP by 10.',
   onLearn = function(p)
      p.bonusMaxHp = (p.bonusMaxHp or 0) + 10
      p.maxHp = p.maxHp + 10
      p.hp = p.hp + 10
   end,
}
registerTalent(Unbreakable)

Berserker = Talent:subclass {
   id = 'berserker',
   branch = 'warrior',
   level = 7,
   name = 'Berserker',
   descr = 'While below half HP, your attack damage bonus is +2.',
   onLearn = function(p) end,
}
registerTalent(Berserker)

ArcaneInsight = Talent:subclass {
   id = 'arcaneInsight',
   branch = 'mage',
   level = 1,
   name = 'Arcane Insight',
   descr = 'Permanently increases your light radius by 1.',
   onLearn = function(p)
      p:changeLightRadius(1)
   end,
}
registerTalent(ArcaneInsight)

MysticArmor = Talent:subclass {
   id = 'mysticArmor',
   branch = 'mage',
   level = 2,
   name = 'Mystic Armor',
   descr = 'Increases your armor by 1.',
   onLearn = function(p)
      p.armor = p.armor + 1
   end,
}
registerTalent(MysticArmor)

NightSight = Talent:subclass {
   id = 'nightSight',
   branch = 'mage',
   level = 3,
   name = 'Night Sight',
   descr = 'Grants permanent night vision.',
   onLearn = function(p)
      p.nightVision = true
      p:recalcFov()
   end,
}
registerTalent(NightSight)

FocusedMind = Talent:subclass {
   id = 'focusedMind',
   branch = 'mage',
   level = 4,
   name = 'Focused Mind',
   descr = 'Increases your attack damage bonus by 1.',
   onLearn = function(p)
      p.talentAttackBonus = (p.talentAttackBonus or 0) + 1
   end,
}
registerTalent(FocusedMind)

ElementalFocus = Talent:subclass {
   id = 'elementalFocus',
   branch = 'mage',
   level = 5,
   name = 'Elemental Focus',
   descr = 'Increases your attack damage bonus by 1.',
   onLearn = function(p)
      p.talentAttackBonus = (p.talentAttackBonus or 0) + 1
   end,
}
registerTalent(ElementalFocus)

ManaFont = Talent:subclass {
   id = 'manaFont',
   branch = 'mage',
   level = 6,
   name = 'Mana Font',
   descr = 'Improves your HP regeneration rate by 10%.',
   onLearn = function(p)
      p.regen = math.floor(p.regen * 0.9)
   end,
}
registerTalent(ManaFont)

ManaWard = Talent:subclass {
   id = 'manaWard',
   branch = 'mage',
   level = 7,
   name = 'Mana Ward',
   descr = 'Gives you an 8% chance to fully negate incoming damage.',
   onLearn = function(p) end,
}
registerTalent(ManaWard)

KeenEye = Talent:subclass {
   id = 'keenEye',
   branch = 'archer',
   level = 1,
   name = 'Keen Eye',
   descr = 'Increases your sight radius by 3.',
   onLearn = function(p)
      p.fovRadiusLight = p.fovRadiusLight + 3
      p:recalcFov()
   end,
}
registerTalent(KeenEye)

Nimble = Talent:subclass {
   id = 'nimble',
   branch = 'archer',
   level = 2,
   name = 'Nimble',
   descr = 'Increases your speed by 1.',
   onLearn = function(p)
      p.speed = p.speed + 1
   end,
}
registerTalent(Nimble)

PreciseStrikes = Talent:subclass {
   id = 'preciseStrikes',
   branch = 'archer',
   level = 3,
   name = 'Precise Strikes',
   descr = 'Increases your critical hit chance by 3%.',
   onLearn = function(p)
      p.critChance = (p.critChance or 5) + 3
   end,
}
registerTalent(PreciseStrikes)

SteadyHand = Talent:subclass {
   id = 'steadyHand',
   branch = 'archer',
   level = 4,
   name = 'Steady Hand',
   descr = 'Increases your attack damage bonus by 1.',
   onLearn = function(p)
      p.talentAttackBonus = (p.talentAttackBonus or 0) + 1
   end,
}
registerTalent(SteadyHand)

Evasion = Talent:subclass {
   id = 'evasion',
   branch = 'archer',
   level = 5,
   name = 'Evasion',
   descr = 'Gives you an 8% chance to dodge an attack entirely.',
   onLearn = function(p) end,
}
registerTalent(Evasion)

HuntersMark = Talent:subclass {
   id = 'huntersMark',
   branch = 'archer',
   level = 6,
   name = "Hunter's Mark",
   descr = 'Increases your critical hit chance by 3%.',
   onLearn = function(p)
      p.critChance = (p.critChance or 5) + 3
   end,
}
registerTalent(HuntersMark)

DeadlyAim = Talent:subclass {
   id = 'deadlyAim',
   branch = 'archer',
   level = 7,
   name = 'Deadly Aim',
   descr = 'Increases your critical hit damage multiplier by 0.5.',
   onLearn = function(p)
      p.critMult = (p.critMult or 2) + 0.5
   end,
}
registerTalent(DeadlyAim)

ShadowStep = Talent:subclass {
   id = 'shadowStep',
   branch = 'thief',
   level = 1,
   name = 'Shadow Step',
   descr = 'Monsters must be 1 tile closer to notice you.',
   onLearn = function(p) end,
}
registerTalent(ShadowStep)

NimbleFingers = Talent:subclass {
   id = 'nimbleFingers',
   branch = 'thief',
   level = 2,
   name = 'Nimble Fingers',
   descr = 'Increases your speed by 1.',
   onLearn = function(p)
      p.speed = p.speed + 1
   end,
}
registerTalent(NimbleFingers)

LightFingers = Talent:subclass {
   id = 'lightFingers',
   branch = 'thief',
   level = 3,
   name = 'Light Fingers',
   descr = 'Increases the number of items you can carry by 1.',
   onLearn = function(p)
      p.maxItems = p.maxItems + 1
   end,
}
registerTalent(LightFingers)

QuickHands = Talent:subclass {
   id = 'quickHands',
   branch = 'thief',
   level = 4,
   name = 'Quick Hands',
   descr = 'Increases your speed by 1.',
   onLearn = function(p)
      p.speed = p.speed + 1
   end,
}
registerTalent(QuickHands)

PoisonUse = Talent:subclass {
   id = 'poisonUse',
   branch = 'thief',
   level = 5,
   name = 'Poison Use',
   descr = 'Increases your attack damage bonus by 1.',
   onLearn = function(p)
      p.talentAttackBonus = (p.talentAttackBonus or 0) + 1
   end,
}
registerTalent(PoisonUse)

Opportunist = Talent:subclass {
   id = 'opportunist',
   branch = 'thief',
   level = 6,
   name = 'Opportunist',
   descr = 'Increases your critical hit chance by 3%.',
   onLearn = function(p)
      p.critChance = (p.critChance or 5) + 3
   end,
}
registerTalent(Opportunist)

Assassinate = Talent:subclass {
   id = 'assassinate',
   branch = 'thief',
   level = 7,
   name = 'Assassinate',
   descr = 'Your first strike on an unaware enemy deals double damage.',
   onLearn = function(p) end,
}
registerTalent(Assassinate)
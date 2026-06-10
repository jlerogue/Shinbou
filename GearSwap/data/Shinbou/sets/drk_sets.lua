---============================================================================
--- DRK Equipment Sets - Shinbou
---============================================================================
--- Built from Shinbou's 2026-06-08 inventory export.
--- Uses the modular DRK framework from Keichii's files.
---
--- Installation:
---   Windower4/addons/GearSwap/data/Shinbou/sets/drk_sets.lua
---============================================================================

sets = {}

local function aug(name, augments)
    return {name = name, augments = augments}
end

-- Weapons / grips
local Caladbolg = aug("Caladbolg", {'Path: A'})
local Apocalypse = aug("Apocalypse", {'Path: A'})
local Montante = aug("Montante +1", {'Path: A'})
local Loxotic = aug("Loxotic Mace +1", {'Path: A'})
local SakpataSword = aug("Sakpata's Sword", {'Path: A'})

-- Odyssey armor
local Sakpata = {
    head = aug("Sakpata's Helm", {'Path: A'}),
    body = aug("Sakpata's Plate", {'Path: A'}),
    hands = aug("Sakpata's Gauntlets", {'Path: A'}),
    legs = aug("Sakpata's Cuisses", {'Path: A'}),
    feet = aug("Sakpata's Leggings", {'Path: A'})
}

local Nyame = {
    head = aug("Nyame Helm", {'Path: B'}),
    body = aug("Nyame Mail", {'Path: B'}),
    hands = aug("Nyame Gauntlets", {'Path: B'}),
    legs = aug("Nyame Flanchard", {'Path: B'}),
    feet = aug("Nyame Sollerets", {'Path: B'})
}

-- DRK capes. Exact augments from export.
local Ankou = {
    TP = aug("Ankou's Mantle", {'DEX+20','Accuracy+20 Attack+20','DEX+10','"Dbl.Atk."+10','Phys. dmg. taken-10%'}),
    WSD_STR = aug("Ankou's Mantle", {'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%'}),
    WSD_VIT = aug("Ankou's Mantle", {'VIT+20','Accuracy+20 Attack+20','VIT+10','Weapon skill damage +10%','Phys. dmg. taken-10%'}),
    Drain = aug("Niht Mantle", {'Attack+13','Dark magic skill +8','"Drain" and "Aspir" potency +24'})
}

-- Accessories with augments from export.
local Abyssal = aug("Abyssal Beads +2", {'Path: A'})
local Coiste = aug("Coiste Bodhar", {'Path: A'})
local Moonshade = aug("Moonshade Earring", {'"Mag.Atk.Bns."+4','TP Bonus +250'})
local Sailfi = aug("Sailfi Belt +1", {'Path: A'})
local Schere = aug("Schere Earring", {'Path: A'})
local Kentarch = aug("Kentarch Belt +1", {'Path: A'})
local Metamor = aug("Metamor. Ring +1", {'Path: A'})
local HeathEarring = aug("Heath. Earring +1", {'System: 1 ID: 1676 Val: 0','Accuracy+13','Mag. Acc.+13','Weapon skill damage +2%'})

--=============================================================================
-- Weapon sets. These names should match state.MainWeapon options.
--=============================================================================

sets.Caladbolg = {main = Caladbolg, sub = "Utu Grip"}
sets.Apocalypse = {main = Apocalypse, sub = "Utu Grip"}
sets.CrepuscularScythe = {main = "Crepuscular Scythe", sub = "Utu Grip"}
sets.DeaconScythe = {main = "Deacon Scythe", sub = "Utu Grip"}
sets.Montante = {main = Montante, sub = "Utu Grip"}
sets.KajaClaymore = {main = "Kaja Claymore", sub = "Utu Grip"}
sets.Naegling = {main = "Naegling", sub = "Blurred Shield +1"}
sets.SakpataSword = {main = SakpataSword, sub = "Blurred Shield +1"}
sets.Loxotic = {main = Loxotic, sub = "Blurred Shield +1"}

-- Legacy aliases only prevent crashes if an old state file is still loaded.
-- The revised DRK_STATES file removes these unavailable weapon names from cycling.
sets.Liberator = sets.Apocalypse
sets.Redemption = sets.CrepuscularScythe
sets.Lycurgos = sets.Montante

--=============================================================================
-- Idle / defensive sets
--=============================================================================

sets.idle = {
    ammo = "Staunch Tathlum",
    head = Sakpata.head,
    body = Sakpata.body,
    hands = Sakpata.hands,
    legs = Sakpata.legs,
    feet = Sakpata.feet,
    neck = "Loricate Torque",
    waist = Sailfi,
    left_ear = "Eabani Earring",
    right_ear = "Etiolation Earring",
    left_ring = "Defending Ring",
    right_ring = "Moonlight Ring",
    back = Ankou.TP
}

sets.idle.PDT = set_combine(sets.idle, {})
sets.idle.MDT = set_combine(sets.idle, {
    left_ring = "Defending Ring",
    right_ring = "Shadow Ring"
})

sets.idleNormal = set_combine(sets.idle, {
    ammo = Coiste,
    neck = Abyssal,
    left_ear = "Telos Earring",
    right_ear = "Sherida Earring",
    right_ring = "Chirich Ring +1",
    waist = "Ioskeha Belt +1"
})

sets.idlePDT = sets.idle.PDT
sets.idleMDT = sets.idle.MDT

sets.MoveSpeed = {
    feet = "Talaria",
    left_ring = "Shneddick Ring"
}
sets.idle.Town = set_combine(sets.idle, sets.MoveSpeed)
sets.Adoulin = set_combine(sets.MoveSpeed, {body = "Councilor's Garb"})

--=============================================================================
-- Engaged / TP sets
--=============================================================================

sets.engaged = {
    ammo = Coiste,
    head = Sakpata.head,
    body = Sakpata.body,
    hands = Sakpata.hands,
    legs = "Ig. Flanchard +3",
    feet = "Flam. Gambieras +2",
    neck = Abyssal,
    waist = "Ioskeha Belt +1",
    left_ear = Schere,
    right_ear = "Sherida Earring",
    left_ring = "Niqmaddu Ring",
    right_ring = "Chirich Ring +1",
    back = Ankou.TP
}
sets.engaged.Normal = sets.engaged

-- Safe melee default for dangerous content: full Sakpata with DT rings.
sets.engaged.PDT = set_combine(sets.engaged, {
    ammo = "Staunch Tathlum",
    head = Sakpata.head,
    body = Sakpata.body,
    hands = Sakpata.hands,
    legs = Sakpata.legs,
    feet = Sakpata.feet,
    left_ring = "Defending Ring",
    right_ring = "Moonlight Ring"
})
sets.engaged.DT = sets.engaged.PDT

-- Accuracy variant for evasive enemies.
sets.engaged.Accu = set_combine(sets.engaged.PDT, {
    ammo = "Crepuscular Pebble",
    left_ear = "Cessance Earring",
    right_ear = "Telos Earring",
    left_ring = "Chirich Ring +1",
    right_ring = "Chirich Ring +1",
    waist = Kentarch
})

sets.engaged.Caladbolg = sets.engaged
sets.engaged.Apocalypse = sets.engaged
sets.engaged.CrepuscularScythe = sets.engaged.PDT
sets.engaged.DeaconScythe = sets.engaged.Accu
sets.engaged.Montante = set_combine(sets.engaged, {waist = "Cornelia's Belt"})
sets.engaged.KajaClaymore = sets.engaged.Accu
sets.engaged.Naegling = set_combine(sets.engaged, {sub = "Blurred Shield +1"})
sets.engaged.SakpataSword = set_combine(sets.engaged, {sub = "Blurred Shield +1"})
sets.engaged.Loxotic = set_combine(sets.engaged, {sub = "Blurred Shield +1"})
sets.engaged.Liberator = sets.engaged.Apocalypse
sets.engaged.Redemption = sets.engaged.CrepuscularScythe
sets.engaged.Lycurgos = sets.engaged.Montante

--=============================================================================
-- Precast: job abilities and fast cast
--=============================================================================

sets.precast = {}
sets.precast.JA = {}

sets.precast.JA["Last Resort"] = {back = Ankou.TP}
sets.precast.JA["Souleater"] = {body = "Ignominy Cuirass +3"}
sets.precast.JA["Weapon Bash"] = {hands = "Ig. Gauntlets +2"}
sets.precast.JA["Dark Seal"] = {head = aug("Fall. Burgeonet +3", {'Enhances "Dark Seal" effect'})}
sets.precast.JA["Diabolic Eye"] = {hands = aug("Fall. Fin. Gaunt. +3", {'Enhances "Diabolic Eye" effect'})}
sets.precast.JA["Nether Void"] = {legs = "Heath. Flanchard +2"}
sets.precast.JA["Arcane Circle"] = {}
sets.precast.JA["Soul Enslavement"] = {body = "Ignominy Cuirass +3"}

sets.precast.FC = {
    ammo = "Incantor Stone",
    head = Sakpata.head,
    body = Sakpata.body,
    hands = Sakpata.hands,
    legs = Sakpata.legs,
    feet = Sakpata.feet,
    neck = "Sanctity Necklace",
    waist = "Witful Belt",
    left_ear = "Loquac. Earring",
    right_ear = "Etiolation Earring",
    left_ring = "Kishar Ring",
    right_ring = "Moonlight Ring",
    back = Ankou.TP
}

--=============================================================================
-- Weaponskill sets
--=============================================================================

-- STR/WSD physical WS base. Used by Savage Blade, Scourge, Cross Reaper, etc.
sets.precast.WS = {
    ammo = "Knobkierrie",
    head = Nyame.head,
    body = "Ignominy Cuirass +3",
    hands = Nyame.hands,
    legs = aug("Fall. Flanchard +3", {'Enhances "Muted Soul" effect'}),
    feet = "Heath. Sollerets +3",
    neck = Abyssal,
    waist = Sailfi,
    left_ear = Moonshade,
    right_ear = "Thrud Earring",
    left_ring = "Regal Ring",
    right_ring = "Niqmaddu Ring",
    back = Ankou.WSD_STR
}

sets.precast.WS.TPBonus = {left_ear = Moonshade}

-- Great Sword: Torcleaver is VIT/WSD and scales very well with TP.
sets.precast.WS["Torcleaver"] = set_combine(sets.precast.WS, {
    head = Nyame.head,
    body = "Ignominy Cuirass +3",
    hands = Nyame.hands,
    legs = aug("Fall. Flanchard +3", {'Enhances "Muted Soul" effect'}),
    feet = Nyame.feet,
    back = Ankou.WSD_VIT
})
sets.precast.WS["Torcleaver"].TPBonus = set_combine(sets.precast.WS["Torcleaver"], sets.precast.WS.TPBonus)

-- Multi-hit GS WS: use Fotia + multi-attack/accuracy pieces rather than pure WSD.
sets.precast.WS["Resolution"] = {
    ammo = Coiste,
    head = "Flam. Zucchetto +2",
    body = Sakpata.body,
    hands = Sakpata.hands,
    legs = "Ig. Flanchard +3",
    feet = "Flam. Gambieras +2",
    neck = "Fotia Gorget",
    waist = "Fotia Belt",
    left_ear = Schere,
    right_ear = "Sherida Earring",
    left_ring = "Niqmaddu Ring",
    right_ring = "Gere Ring",
    back = Ankou.TP
}
sets.precast.WS["Scourge"] = set_combine(sets.precast.WS, {})
sets.precast.WS["Ground Strike"] = set_combine(sets.precast.WS, {})

-- Scythe WS.
sets.precast.WS["Catastrophe"] = set_combine(sets.precast.WS, {})
sets.precast.WS["Cross Reaper"] = set_combine(sets.precast.WS, {})
sets.precast.WS["Quietus"] = set_combine(sets.precast.WS, {})
sets.precast.WS["Insurgency"] = set_combine(sets.precast.WS["Resolution"], {})
sets.precast.WS["Entropy"] = set_combine(sets.precast.WS["Resolution"], {
    head = "Hjarrandi Helm",
    body = Sakpata.body,
    legs = Sakpata.legs,
    feet = Sakpata.feet,
    back = Ankou.TP
})
sets.precast.WS["Guillotine"] = set_combine(sets.precast.WS["Resolution"], {})

-- Great Axe / Sword / Club.
sets.precast.WS["Upheaval"] = set_combine(sets.precast.WS["Torcleaver"], {})
sets.precast.WS["Steel Cyclone"] = set_combine(sets.precast.WS, {})
sets.precast.WS["Savage Blade"] = set_combine(sets.precast.WS, {})
sets.precast.WS["Savage Blade"].TPBonus = set_combine(sets.precast.WS["Savage Blade"], sets.precast.WS.TPBonus)
sets.precast.WS["Black Halo"] = set_combine(sets.precast.WS, {})

-- Dark/magical WS.
sets.precast.WS["Sanguine Blade"] = {
    ammo = "Pemphredo Tathlum",
    head = "Pixie Hairpin +1",
    body = Nyame.body,
    hands = Nyame.hands,
    legs = Nyame.legs,
    feet = Nyame.feet,
    neck = "Sibyl Scarf",
    waist = "Orpheus's Sash",
    left_ear = "Friomisi Earring",
    right_ear = Moonshade,
    left_ring = "Archon Ring",
    right_ring = "Dingir Ring",
    back = Ankou.WSD_STR
}
sets.precast.WS["Sanguine Blade"].TPBonus = set_combine(sets.precast.WS["Sanguine Blade"], sets.precast.WS.TPBonus)

--=============================================================================
-- Midcast magic
--=============================================================================

sets.midcast = {}

sets.midcast.DarkMagic = {
    ammo = "Pemphredo Tathlum",
    head = aug("Fall. Burgeonet +3", {'Enhances "Dark Seal" effect'}),
    body = "Heath. Cuirass +2",
    hands = "Heath. Gauntlets +2",
    legs = aug("Fall. Flanchard +3", {'Enhances "Muted Soul" effect'}),
    feet = "Heath. Sollerets +3",
    neck = "Erra Pendant",
    waist = "Eschan Stone",
    left_ear = "Gwati Earring",
    right_ear = "Enervating Earring",
    left_ring = Metamor,
    right_ring = "Stikini Ring +1",
    back = Ankou.Drain
}
sets.midcast["Dark Magic"] = sets.midcast.DarkMagic

sets.midcast.Drain = set_combine(sets.midcast.DarkMagic, {
    head = "Pixie Hairpin +1",
    body = "Heath. Cuirass +2",
    feet = "Ratri Sollerets",
    waist = "Fucho-no-Obi",
    left_ring = "Archon Ring",
    right_ring = "Evanescence Ring",
    back = Ankou.Drain
})
sets.midcast.Aspir = sets.midcast.Drain
sets.midcast["Drain"] = sets.midcast.Drain
sets.midcast["Drain II"] = sets.midcast.Drain
sets.midcast["Drain III"] = sets.midcast.Drain
sets.midcast["Aspir"] = sets.midcast.Aspir
sets.midcast["Aspir II"] = sets.midcast.Aspir
sets.midcast["Aspir III"] = sets.midcast.Aspir

sets.midcast.Stun = set_combine(sets.midcast.DarkMagic, {
    waist = "Witful Belt",
    left_ear = "Loquac. Earring",
    right_ring = "Kishar Ring"
})

sets.midcast.Absorb = set_combine(sets.midcast.DarkMagic, {
    hands = "Heath. Gauntlets +2",
    legs = "Heath. Flanchard +2"
})
sets.midcast["Absorb-TP"] = sets.midcast.Absorb
sets.midcast["Absorb-STR"] = sets.midcast.Absorb
sets.midcast["Absorb-DEX"] = sets.midcast.Absorb
sets.midcast["Absorb-VIT"] = sets.midcast.Absorb
sets.midcast["Absorb-AGI"] = sets.midcast.Absorb
sets.midcast["Absorb-INT"] = sets.midcast.Absorb
sets.midcast["Absorb-MND"] = sets.midcast.Absorb
sets.midcast["Absorb-CHR"] = sets.midcast.Absorb
sets.midcast["Absorb-ACC"] = sets.midcast.Absorb
sets.midcast["Absorb-Attri"] = sets.midcast.Absorb

sets.midcast.EnfeeblingMagic = set_combine(sets.midcast.DarkMagic, {
    neck = "Sanctity Necklace",
    waist = "Acuity Belt",
    left_ring = Metamor,
    right_ring = "Stikini Ring +1"
})
sets.midcast["Enfeebling Magic"] = sets.midcast.EnfeeblingMagic

sets.midcast.ElementalMagic = {
    ammo = "Pemphredo Tathlum",
    head = "Pixie Hairpin +1",
    body = Nyame.body,
    hands = Nyame.hands,
    legs = Nyame.legs,
    feet = Nyame.feet,
    neck = "Sibyl Scarf",
    waist = "Orpheus's Sash",
    left_ear = "Friomisi Earring",
    right_ear = "Regal Earring",
    left_ring = Metamor,
    right_ring = "Dingir Ring",
    back = Ankou.WSD_STR
}
sets.midcast["Elemental Magic"] = sets.midcast.ElementalMagic

sets.midcast.EnhancingMagic = set_combine(sets.idle.PDT, {
    waist = "Embla Sash",
    left_ear = "Andoaa Earring",
    right_ring = "Stikini Ring +1"
})
sets.midcast["Enhancing Magic"] = sets.midcast.EnhancingMagic
sets.midcast["Dread Spikes"] = set_combine(sets.midcast.EnhancingMagic, {body = "Heath. Cuirass +2"})
sets.midcast["Endark"] = sets.midcast.EnhancingMagic
sets.midcast["Endark II"] = sets.midcast.EnhancingMagic

--=============================================================================
-- Enmity / utility / compatibility
--=============================================================================

sets.Enmity = {
    ammo = "Staunch Tathlum",
    head = Sakpata.head,
    body = "Emet Harness",
    hands = Sakpata.hands,
    legs = Sakpata.legs,
    feet = Sakpata.feet,
    neck = "Unmoving Collar",
    waist = "Plat. Mog. Belt",
    left_ear = "Cryptic Earring",
    right_ear = "Friomisi Earring",
    left_ring = "Begrudging Ring",
    right_ring = "Moonlight Ring",
    back = Ankou.TP
}
sets.precast.JA["Provoke"] = sets.Enmity
sets.midcast.Enmity = sets.Enmity

sets.buff = {}
sets.buff.Doom = {
    neck = "Unmoving Collar",
    waist = Sailfi,
    left_ring = "Defending Ring",
    right_ring = "Moonlight Ring"
}

sets.idle.XP = sets.idleNormal
sets.meleeXp = sets.engaged
sets.precast.FC["Dark Magic"] = sets.precast.FC
sets.precast.FC["Elemental Magic"] = sets.precast.FC
sets.precast.FC["Enfeebling Magic"] = sets.precast.FC
sets.precast.FC["Enhancing Magic"] = sets.precast.FC

Config = {}

-- Jobs that will trigger NPC aggression
Config.HostileJobs = {
    'police',
    'sheriff',
    'bcso',
    'ambulance',
    'mechanic',
    'taxi'
}

-- NPC models that will become aggressive (general hostility)
Config.HostileNPCTypes = {
    'g_m_y_lost_01',    --Lost MC
    'g_m_y_lost_02',
    'g_m_y_lost_03',
    'g_f_y_lost_01',
    'g_m_y_mexgoon_01', --Vagos Gang
    'g_m_y_mexgoon_02',
    'g_m_y_mexgoon_03',
    'g_f_y_vagos_01',
    'g_m_y_korean_01',  --Korean Racer/Gang
    'g_m_y_korean_02',
    'g_m_y_salvaboss_01',   --Salva Gang
    'g_m_y_salvagoon_01',
    'g_m_y_salvagoon_02',
    'g_m_y_salvagoon_03',
    'g_m_y_famca_01',   --Families Gang
    'g_m_y_famdnf_01',
    'g_m_y_famfor_01',
    'g_f_y_families_01',
    'mp_m_famdd_01',
    'csb_ballasog',     --Ballas
    'g_f_y_ballas_01',
    'g_m_y_ballaeast_01',
    'g_m_y_ballaorig_01',
    'g_m_y_ballasout_01',
    'ig_ballasog',
}

-- Specific NPC models that are hostile to specific jobs only
Config.SpecificNPCHostility = {
    -- Lost MC
    ['g_m_y_lost_01'] = {
        'police',
        'sheriff',
        'bcso'
    },
    ['g_m_y_lost_02'] = {
        'police',
        'sheriff',
        'bcso'
    },
    ['g_m_y_lost_03'] = {
        'police',
        'sheriff',
        'bcso'
    },
    ['g_f_y_lost_01'] = {
        'police',
        'sheriff',
        'bcso'
    },

    --Vagos Gang
    ['g_m_y_mexgoon_01'] = {
        'police',
        'sheriff',
        'bcso'
    },
    ['g_m_y_mexgoon_02'] = {
        'police',
        'sheriff',
        'bcso'
    },
    ['g_m_y_mexgoon_03'] = {
        'police',
        'sheriff',
        'bcso'
    },
    ['g_f_y_vagos_01'] = {
        'police',
        'sheriff',
        'bcso'
    },

    --Korean Racer/Gang
    ['g_m_y_korean_01'] = {
        'police',
        'sheriff',
        'bcso',
    },
    ['g_m_y_korean_02'] = {
        'police',
        'sheriff',
        'bcso',
    },

    --Salva Gang
    ['g_m_y_salvaboss_01'] = {
        'police',
        'sheriff',
        'bcso',
    },
    ['g_m_y_salvagoon_01'] = {
        'police',
        'sheriff',
        'bcso',
    },
    ['g_m_y_salvagoon_02'] = {
        'police',
        'sheriff',
        'bcso',
    },
    ['g_m_y_salvagoon_03'] = {
        'police',
        'sheriff',
        'bcso',
    },

    --Families Gang
    ['g_m_y_famca_01'] = {
        'police',
        'sheriff',
        'bcso',
    },
    ['g_m_y_famdnf_01'] = {
        'police',
        'sheriff',
        'bcso',
    },
    ['g_m_y_famfor_01'] = {
        'police',
        'sheriff',
        'bcso',
    },
    ['g_f_y_families_01'] = {
        'police',
        'sheriff',
        'bcso',
    },
    ['mp_m_famdd_01'] = {
        'police',
        'sheriff',
        'bcso',
    },

    -- Ballas
    ['g_m_y_ballasout_01'] = {
        'police',
        'sheriff',
        'bcso',
        'ambulance'
    },
    ['csb_ballasog'] = {
        'police',
        'sheriff',
        'bcso',
        'ambulance'
    },
    ['g_f_y_ballas_01'] = {
        'police',
        'sheriff',
        'bcso',
        'ambulance'
    },
    ['g_m_y_ballaeast_01'] = {
        'police',
        'sheriff',
        'bcso',
        'ambulance'
    },
    ['g_m_y_ballaorig_01'] = {
        'police',
        'sheriff',
        'bcso',
        'ambulance'
    },
    ['ig_ballasog'] = {
        'police',
        'sheriff',
        'bcso',
        'ambulance'
    }
}

-- Weapon chances for specific NPCs (percentages, total can be <100 for chance of no weapon)
Config.NPCWeaponChances = {
    [GetHashKey('g_m_y_lost_01')] = {
        { weapon = 'WEAPON_MICROSMG', chance = 10 },   -- 10% Uzi
        { weapon = 'WEAPON_PISTOL', chance = 25 },     -- 25% Pistol
        { weapon = 'WEAPON_KNIFE', chance = 35 },      -- 35% Knife
        { weapon = 'WEAPON_BAT', chance = 25 },        -- 25% Bat
        -- 5% chance for no weapon (total is 95)
    },
    [GetHashKey('g_m_y_lost_02')] = {
        { weapon = 'WEAPON_PISTOL', chance = 20 },
        { weapon = 'WEAPON_BAT', chance = 30 },
        { weapon = 'WEAPON_KNIFE', chance = 20 },
        -- 30% chance for no weapon
    },
    -- Add more NPCs as needed
}

-- Distance at which NPCs will detect players
Config.DetectionDistance = 20.0

-- How long NPCs stay aggressive (in milliseconds)
Config.AggressionDuration = 30000 -- 30 seconds

-- Whether to show debug messages
Config.Debug = false

-- Areas where this behavior is active (leave empty for everywhere)
Config.RestrictedAreas = {
    -- Example: {x = 100.0, y = 200.0, z = 30.0, radius = 50.0}
}

-- Whether to exclude certain areas
Config.ExcludeAreas = {
    -- Example: {x = 500.0, y = 600.0, z = 30.0, radius = 100.0}
}

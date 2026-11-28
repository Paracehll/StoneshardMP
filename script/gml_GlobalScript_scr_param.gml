function scr_param(arg0, arg1 = true, arg2 = "")
{
    var _needChange = arg1;
    var _space = scr_actionsLogGetSpace();
    var _openRoundBracket = scr_actionsLogGetSymbol("openRoundBracket");
    var _closeRoundBracket = scr_actionsLogGetSymbol("closeRoundBracket");
    mobIndex = -1;
    var array = global.enemy_balance_csv;
    var _size = array_length(array);
    
    for (var i = 0; i < _size; i++)
    {
        if (array[i][0] == arg0)
        {
            mobIndex = i;
            break;
        }
    }
    
    if (mobIndex == -1)
    {
        var _object_name = object_get_name(object_index);
        
        for (var i = 0; i < _size; i++)
        {
            if (array[i][2] == _object_name)
            {
                mobIndex = i;
                break;
            }
        }
        
        if (mobIndex == -1)
        {
            show_message_async(_object_name + " can't find mob stats");
            mobIndex = 1;
        }
    }
    
    faction_key = scr_GetMobParametrString("faction");
    subfaction_key = arg0;
    
    if (!object_is_ancestor(object_index, o_animals) && !object_is_ancestor(object_index, o_stupid_beast) && !object_is_ancestor(object_index, o_dummy_parent) && !object_is_ancestor(object_index, o_bird_parent) && object_index != o_ancientTroll && object_index != o_npc_miller_dog && object_index != o_npc_hunter_dogRW)
        subfaction_key = faction_key;
    
    if (arg2 != "")
        subfaction_key = arg2;
    
    scr_faction_map_add(id);
    var _id_index = -1;
    var _ai_array_length = array_length(global.animals_ai);
    
    for (var i = 0; i < _ai_array_length; i++)
    {
        if (global.animals_ai[i][0] == subfaction_key)
        {
            _id_index = i;
            break;
        }
    }
    
    if (_id_index >= 0)
    {
        var _length = array_length(global.animals_ai[0]);
        
        for (var i = 0; i < _length; i++)
        {
            var _mob_name = global.animals_ai[0][i];
            var _ai_number = string_to_real(global.animals_ai[_id_index][i]);
            
            if (_ai_number == 1)
                combat_array[array_length(combat_array)] = _mob_name;
            else if (_ai_number == 2)
                threat_array[array_length(threat_array)] = _mob_name;
            else if (_ai_number == 3)
                flee_array[array_length(flee_array)] = _mob_name;
        }
    }
    
    name = arg0;
    unitParamName = arg0;
    size = scr_GetMobParametr("size");
    bSTR = scr_GetMobParametr("STR");
    bAGL = scr_GetMobParametr("AGL");
    bPRC = scr_GetMobParametr("PRC");
    bVIT = scr_GetMobParametr("Vitality");
    bWIL = scr_GetMobParametr("WIL");
    STR = bSTR;
    AGL = bAGL;
    PRC = bPRC;
    VIT = bVIT;
    WIL = bWIL;
    bAvoiding_Trap = scr_GetMobParametr("Avoiding_Chance");
    Trap_Awareness = scr_GetMobParametr("Trap_Awareness");
    Trap_Disarm_Chance = scr_GetMobParametr("Trap_Disarm_Chance");
    bBleeding_Chance = scr_GetMobParametr("Bleeding_Chance");
    bStun_Chance = scr_GetMobParametr("Stun_Chance");
    bDaze_Chance = scr_GetMobParametr("Daze_Chance");
    bKnockback_Chance = scr_GetMobParametr("Knockback_Chance");
    bImmob_Chance = scr_GetMobParametr("Immob_Chance");
    bStagger_Chance = scr_GetMobParametr("Stagger_Chance");
    bMiracle_Chance = scr_GetMobParametr("Miracle_Chance");
    bMiracle_Power = scr_GetMobParametr("Miracle_Power");
    bMiscast_Chance = scr_GetMobParametr("Miscast_Chance");
    Tier = scr_GetMobParametr("Tier");
    bSwimming_Cost = scr_GetMobParametr("Swimming_Cost");
    Swimming_Cost = bSwimming_Cost;
    bBonus_Range = scr_GetMobParametr("Bonus_Range");
    brange = 1 + bBonus_Range;
    range = brange;
    bVSN = scr_GetMobParametr("VIS");
    VSN = bVSN;
    night_vision = scr_GetMobParametr("night_vision");
    is_hostile = scr_GetMobParametr("is_hostile");
    is_pyrophobic = scr_GetMobParametr("is_pyrophopic");
    
    if (_needChange)
    {
        bHP = scr_GetMobParametr("HP");
        
        if (!is_real(bHP))
            bHP = 0;
        
        HP = bHP;
        bmax_hp = 0;
        max_hp = HP;
        max_hp_cosnt = max_hp;
        bMP = scr_GetMobParametr("MP");
        
        if (!is_real(bMP))
            bMP = 0;
        
        MP = bMP;
    }
    
    bDEF = 1;
    max_mp = MP;
    bMP_Restoration = 1;
    Head_DEF = scr_GetMobParametr("Head_DEF");
    Body_DEF = scr_GetMobParametr("Body_DEF");
    Arms_DEF = scr_GetMobParametr("Arms_DEF");
    Legs_DEF = scr_GetMobParametr("Legs_DEF");
    bHead_DEF = Head_DEF;
    bBody_DEF = Body_DEF;
    bArms_DEF = Arms_DEF;
    bLegs_DEF = Legs_DEF;
    bDEF = bHead_DEF + bBody_DEF + bArms_DEF + bLegs_DEF;
    Armor_Type = scr_GetMobParametr("armor");
    bDMG = 0;
    DMG = 0;
    var _Slashing = scr_GetMobParametrSearchIndex("Slashing_Damage");
    var _Rending = scr_GetMobParametrSearchIndex("Rending_Damage");
    var _Blunt = scr_GetMobParametrSearchIndex("Blunt_Damage");
    var _Piercing = scr_GetMobParametrSearchIndex("Piercing_Damage");
    var _max_dmg = 0;
    var _num = _Slashing;
    var _number = _num;
    
    for (var i = _num; i <= (_num + 12); i++)
    {
        var _dmg = scr_real_lite(array[mobIndex][i]);
        bDMG += _dmg;
    }
    
    DMG = bDMG;
    var _rending_value = scr_real_lite(array[mobIndex][_Rending]);
    var _slashing_value = scr_real_lite(array[mobIndex][_Slashing]);
    var _blunt_value = scr_real_lite(array[mobIndex][_Blunt]);
    var _piercing_value = scr_real_lite(array[mobIndex][_Piercing]);
    var _max_value = _slashing_value;
    var _max_type = array[0][_Slashing];
    
    if (_rending_value > _max_value)
    {
        _max_value = _rending_value;
        _max_type = array[0][_Rending];
    }
    
    if (_blunt_value > _max_value)
    {
        _max_value = _blunt_value;
        _max_type = array[0][_Blunt];
    }
    
    if (_piercing_value > _max_value)
    {
        _max_value = _piercing_value;
        _max_type = array[0][_Piercing];
    }
    
    DamageType = _max_type;
    var _name = scr_GetMobParametrString("name");
    name = ds_map_find_value(global.enemy_name, _name);
    var _type = scr_GetMobParametrString("type");
    typeID = _type;
    
    if (__is_undefined(name))
        name = "";
    
    faction = ds_map_find_value(global.enemy_faction, faction_key);
    
    if (__is_undefined(faction))
        faction = faction_key;
    
    type = ds_map_find_value(global.enemy_type, _type);
    
    if (__is_undefined(type))
        type = _type;
    else if (faction_key != "Neutral" && show_faction && faction_key != "Mercenary")
        type += (_space + _openRoundBracket + faction + _closeRoundBracket);
    
    if (descID != "")
        desc = ds_map_find_value(global.enemy_desc, descID);
    else
        desc = ds_map_find_value(global.enemy_desc, _name);
    
    if (__is_undefined(desc))
        desc = _name;
    
    if (!object_is_ancestor(object_index, o_simple_NPC))
    {
        if (_needChange)
            ArmorDurability = 100;
        
        bPain_Resistance = scr_GetMobParametr("Pain_Resistance");
        
        if (bPain_Resistance >= 100)
            Pain_Immunity = true;
        
        bKnockback_Resistance = 0;
        bSlashing_Damage = scr_GetMobParametr("Slashing_Damage");
        bPiercing_Damage = scr_GetMobParametr("Piercing_Damage");
        bBlunt_Damage = scr_GetMobParametr("Blunt_Damage");
        bRending_Damage = scr_GetMobParametr("Rending_Damage");
        bFire_Damage = scr_GetMobParametr("Fire_Damage");
        bShock_Damage = scr_GetMobParametr("Shock_Damage");
        bPoison_Damage = scr_GetMobParametr("Poison_Damage");
        bCaustic_Damage = scr_GetMobParametr("Caustic_Damage");
        bFrost_Damage = scr_GetMobParametr("Frost_Damage");
        bArcane_Damage = scr_GetMobParametr("Arcane_Damage");
        bUnholy_Damage = scr_GetMobParametr("Unholy_Damage");
        bSacred_Damage = scr_GetMobParametr("Sacred_Damage");
        bPsionic_Damage = scr_GetMobParametr("Psionic_Damage");
        bPhysical_Resistance = scr_GetMobParametr("Physical_Resistance");
        bNature_Resistance = scr_GetMobParametr("Natural_Resistance");
        bMagic_Resistance = scr_GetMobParametr("Magical_Resistance");
        bSlashing_Resistance = scr_GetMobParametr("Slashing_Resistance");
        bPiercing_Resistance = scr_GetMobParametr("Piercing_Resistance");
        bBlunt_Resistance = scr_GetMobParametr("Blunt_Resistance");
        bRending_Resistance = scr_GetMobParametr("Rending_Resistance");
        bFire_Resistance = scr_GetMobParametr("Fire_Resistance");
        bShock_Resistance = scr_GetMobParametr("Shock_Resistance");
        bPoison_Resistance = scr_GetMobParametr("Poison_Resistance");
        bCaustic_Resistance = scr_GetMobParametr("Caustic_Resistance");
        bFrost_Resistance = scr_GetMobParametr("Frost_Resistance");
        bArcane_Resistance = scr_GetMobParametr("Arcane_Resistance");
        bUnholy_Resistance = scr_GetMobParametr("Unholy_Resistance");
        bSacred_Resistance = scr_GetMobParametr("Sacred_Resistance");
        bPsionic_Resistance = scr_GetMobParametr("Psionic_Resistance");
        bStun_Resistance = scr_GetMobParametr("Stun_Resistance");
        bCooldown_Reduction = 100 + scr_GetMobParametr("Cooldown_Reduction");
        bBleeding_Resistance = scr_GetMobParametr("Bleeding_Resistance");
        bKnockback_Resistance = scr_GetMobParametr("Knockback_Resistance");
        Move_Immunity = scr_GetMobParametr("Move_Immunity");
        Knockback_Immunity = Move_Immunity;
        Immob_Immunity = scr_GetMobParametr("Immob_Immunity");
        unit_can_swap = scr_GetMobParametr("Move_Immunity") != 1;
        Bleeding_Immunity = scr_GetMobParametr("Bleeding_Immunity");
        Stun_Immunity = scr_GetMobParametr("Control_Immunity");
        Effect_Immunity = scr_GetMobParametr("Effect_Immunity");
        material_type = scr_GetMobParametr("matter");
        scr_mob_material_type(material_type);
        spawn_type = scr_GetMobParametrString("category1");
        __dsDebuggerListClear(resistance_list);
        mob_category1 = spawn_type;
        mob_category2 = scr_GetMobParametrString("category2");
        
        if (spawn_type == "Boss" || spawn_type == "Cave Boss")
            isMiniboss = true;
        
        ds_list_add(resistance_list, "Fortitude", "Physical_Resistance", "Nature_Resistance", "Magic_Resistance", "Slashing_Resistance", "Piercing_Resistance", "Blunt_Resistance", "Rending_Resistance", "Fire_Resistance", "Shock_Resistance", "Poison_Resistance", "Caustic_Resistance", "Frost_Resistance", "Arcane_Resistance", "Unholy_Resistance", "Sacred_Resistance", "Psionic_Resistance", "Stun_Resistance", "Knockback_Resistance", "Bleeding_Resistance", "Pain_Resistance");
        bPyromantic_Power = scr_GetMobParametr("Pyromantic_Power");
        bGeomantic_Power = scr_GetMobParametr("Geomantic_Power");
        bVenomantic_Power = scr_GetMobParametr("Venomantic_Power");
        bElectromantic_Power = scr_GetMobParametr("Electromantic_Power");
        bCryomantic_Power = scr_GetMobParametr("Cryomantic_Power");
        bArcanistic_Power = scr_GetMobParametr("Arcanistic_Power");
        bAstromantic_Power = scr_GetMobParametr("Astromantic_Power");
        bPsimantic_Power = scr_GetMobParametr("Psimantic_Power");
        bEVS = scr_GetMobParametr("EVS");
        bHit_Chance = scr_GetMobParametr("Hit_Chance");
        _name = scr_GetMobParametr("trophy");
        
        if (is_string(_name))
            minibossTrophy = __asset_get_index("o_loot_" + _name);
        
        bCTA = scr_GetMobParametr("CTA");
        bCRT = scr_GetMobParametr("CRT");
        bCRTD = 125 + scr_GetMobParametr("CRTD");
        bFMB = scr_GetMobParametr("FMB");
        bFortitude = scr_GetMobParametr("Fortitude");
        bBodypart_Damage += scr_GetMobParametr("Bodypart_Damage");
        bHealth_Restoration = scr_GetMobParametr("Health_Restoration");
        bHealing_Received += scr_GetMobParametr("Healing_Received");
        bMP_Restoration = scr_GetMobParametr("MP_Restoration");
        bArmor_Piercing = scr_GetMobParametr("Armor_Piercing");
        bDamage_Returned = scr_GetMobParametr("Damage_Returned");
        bCrit_Avoid = scr_GetMobParametr("Crit_Avoid");
        bLifesteal = scr_GetMobParametr("Lifesteal");
        bManasteal = scr_GetMobParametr("Manasteal");
        bMagic_Power = 100 + scr_GetMobParametr("Magic_Power");
        bPRR = scr_GetMobParametr("PRR");
        bBlock_Power = scr_GetMobParametr("Block_Power");
        bBlock_Recovery = scr_GetMobParametr("Block_Recovery");
        weapon = scr_GetMobParametr("weapon");
        can_block = scr_GetMobParametr("canBlock");
        threat_time_max = scr_GetMobParametr("Threat_Time");
        bthreat_time_max = threat_time_max;
        var _morale = scr_GetMobParametrString("Morale");
        
        if (_morale == "")
            _morale = 100;
        else
            _morale = string_to_real(_morale);
        
        if (_morale == 0)
            Morale = 0;
        else
            Morale = _morale / 100;
        
        morale_k = Morale;
        Pattern = scr_GetMobParametr("pattern");
        
        if (Pattern == "Mage")
        {
            is_mage = true;
            brange = 1;
            range = 1;
        }
        else if (Pattern != "Ranger")
        {
            brange = 1;
            range = 1;
        }
        
        if (_needChange)
        {
            var _ip = scr_GetMobParametr("IP");
            
            if (_ip > 0)
            {
                injury_point = _ip;
                ds_map_replace(Body_Parts_map, "head", _ip);
                ds_map_replace(Body_Parts_map, "tors", _ip);
                ds_map_replace(Body_Parts_map, "lhand", _ip);
                ds_map_replace(Body_Parts_map, "rhand", _ip);
                ds_map_replace(Body_Parts_map, "legs", _ip);
                ds_map_replace(Body_Parts_map, "rlegs", _ip);
            }
            
            Body_Part_available = [];
            var _head = scr_GetMobParametr("Head");
            var _tors = scr_GetMobParametr("Torso");
            var _legs = scr_GetMobParametr("Left_Leg");
            var _rlegs = scr_GetMobParametr("Right_Leg");
            var _lhand = scr_GetMobParametr("Left_Hand");
            var _rhand = scr_GetMobParametr("Right_Hand");
            
            if (_head)
                array_push(Body_Part_available, "head");
            
            if (_tors)
                array_push(Body_Part_available, "tors");
            
            if (_legs)
                array_push(Body_Part_available, "legs");
            
            if (_rlegs)
                array_push(Body_Part_available, "rlegs");
            
            if (_lhand)
                array_push(Body_Part_available, "lhand");
            
            if (_rhand)
                array_push(Body_Part_available, "rhand");
            
            if (array_length(Body_Part_available) == 0)
            {
                show_message_async(unitParamName + " need to fill bodyparts");
                array_push(Body_Part_available, "tors");
            }
        }
        
        gain_xp = scr_GetMobParametr("XP");
        no_tp = scr_GetMobParametr("noTP");
        max_dmg = bDMG;
        var _isUndead = _type == "undead";
        var _isBeast = _type == "beast";
        priorityStunAvoid = -15 + (_isUndead * 30);
        priorityTrapBear = -60 + (_isUndead * 30);
        priorityTrapSpike = -60 + (_isUndead * 60);
        priorityAreaFire = -100 + (_isUndead * 60);
        priorityAreaInferno = -100 + (_isUndead * 60);
        priorityAreaMagma = -60 + (_isUndead * 40);
        priorityEarthQuake = -45 + (_isUndead * 40);
        priorityDanger = -30 + (_isUndead * 30);
        priorityBurningOffering = -100;
        
        if (_isUndead)
        {
            pathfind_script = astar_grid_path_undead;
            pathfind_undead = true;
        }
        
        if (is_flying)
            pathfind_script = astar_grid_path_flying;
        
        if (_isUndead || _type == "vampire")
            priorityBurningOffering = 0;
        
        if (_isUndead || _type == "spectre")
            Coma_Immunity = true;
        
        scr_atr_calc(id);
        
        if (_isBeast)
        {
            var _half_hp = 0.5 * max_hp;
            Fried_Meat_Scale = _half_hp;
            Rotten_Meat_Scale = _half_hp;
            
            if (global.floor_counter == 0)
                interruption_voice_tag = "interruptionBeasts";
        }
        
        canDisarm = scr_GetMobParametr("canDisarm");
        
        if (canDisarm)
            scr_enemy_create_invisible_consum(6188, 100, 100);
    }
    
    if (_needChange)
    {
        if (typeID == "undead" && faction_key == "Undead")
        {
            ArmorDurability = irandom_range(33, 90);
            
            if (isMiniboss)
                ArmorDurability = irandom_range(60, 90);
        }
    }
    
    if (bDEF == 0)
        ArmorDurability = 0;
    
    if (is_pyrophobic)
        scr_create_skill_passive(3063);
    
    if (night_vision)
        scr_create_skill_passive(8421);
}

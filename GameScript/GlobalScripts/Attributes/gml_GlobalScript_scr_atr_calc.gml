function scr_atr_calc(arg0 = id, arg1 = false)
{
    var enemy_targ = 3805;
    
    if (!instance_exists(arg0))
        return 0;
    
    if (arg0 != 5376 && arg0 != 3804)
        enemy_targ = arg0;
    
    var isPlayer = is_player(arg0);
    
    if (isPlayer && !instance_exists(o_player))
        return 0;
    
    if (arg0 != 5376 && !isPlayer)
    {
        if (room == r_test)
            return 0;
        
        with (enemy_targ)
        {
            if (HP < 1)
                return 0;
            
            if (!is_simple)
            {
                scr_enemy_buff_buffer();
                var _vit = scr_buff_param("Vitality");
                var _agl = scr_buff_param("AGL");
                var _str = scr_buff_param("STR");
                var _prc = scr_buff_param("PRC");
                var _will = scr_buff_param("WIL");
                STR = clamp(bSTR + _str, 2, 30);
                AGL = clamp(bAGL + _agl, 2, 30);
                PRC = clamp(bPRC + _prc, 2, 30);
                Vitality = clamp(bVIT + _vit, 2, 30);
                WIL = clamp(bWIL + _will, 2, 30);
                Avoiding_Trap = bAvoiding_Trap;
                Bonus_Range = scr_buff_param("Bonus_Range");
                
                if (is_mage)
                    Bonus_Range += bBonus_Range;
                
                Charge_Distance = scr_buff_param("Charge_Distance");
                Arcanistic_Distance = scr_buff_param("Arcanistic_Distance");
                
                if (!is_mage && !is_shoot)
                    Bonus_Range = 0;
                
                range = max(1, (brange + scr_buff_param("range")) * ((100 + Bonus_Range) / 100));
                
                if (is_mage)
                    range = min(1, range);
                
                MP_turn = scr_buff_param("MP_turn");
                HP_turn = scr_buff_param("HP_turn");
                
                if (!arg1)
                {
                    var relation = HP / max_hp;
                    
                    if (attributes_owner_depender && instance_exists(owner))
                    {
                        var _owner_hp = (object_index == o_astral_phantasm) ? (owner.Magic_Power / 100) : (owner.Magic_Power / 100);
                        max_hp = (bHP * _owner_hp * (1.05 - (scr_tile_distance_min(id, owner) * 0.05))) + scr_buff_param("max_hp");
                    }
                    else
                    {
                        max_hp = math_round(bHP + scr_buff_param("max_hp"));
                    }
                    
                    max_hp = math_round(max(1, max_hp));
                    HP = math_round(max_hp * relation);
                    Health_Threshold = clamp(100 - scr_Health_Threshold_calc(isPlayer), 0, 100);
                    var _hpChange = (max_hp * Health_Threshold) / 100;
                    
                    if (HP > _hpChange)
                        HP = math_round(_hpChange);
                    
                    if (HP < 1)
                        HP = 1;
                    
                    Max_Energy_Threshold = clamp(100 + scr_buff_param("Max_Energy_Threshold"), 0, 100);
                    
                    if (max_mp != 0 && bMP != 0)
                    {
                        var _relat = MP / max_mp;
                        
                        if (!is_real(_relat))
                            _relat = 1;
                        
                        max_mp = max(1, math_round(bMP + scr_buff_param("max_mp")));
                        MP = math_round(max_mp * _relat);
                        var _mpChange = (max_mp * Max_Energy_Threshold) / 100;
                        
                        if (MP > _mpChange)
                            MP = _mpChange;
                        
                        MP = math_round(MP);
                    }
                }
                
                MP_Restoration = bMP_Restoration + scr_buff_param("MP_Restoration");
                PRR = clamp(bPRR + scr_buff_param("PRR"), 0, 100);
                scr_def_calc(isPlayer);
                Weapon_Damage = clamp(100 + scr_buff_param("Weapon_Damage"), 25, 200);
                Swimming_Cost = bSwimming_Cost + scr_buff_param("Swimming_Cost");
                CRTD = clamp(bCRTD + scr_buff_param("CRTD"), 125, 250);
                Crit_Avoid = clamp(bCrit_Avoid + scr_buff_param("Crit_Avoid"), -20, 100);
                Block_PowerMax = max(0, bBlock_Power + scr_buff_param("Block_Power"));
                Block_Recovery = clamp(bBlock_Recovery + scr_buff_param("Block_Recovery") + 5, 1, 100);
                Block_Power = math_round(Block_PowerMax * Block_RecoveryStatus);
                Armor_Piercing = clamp(bArmor_Piercing + scr_buff_param("Armor_Piercing"), 0, 100);
                Spell_Armor_Piercing = clamp(bSpell_Armor_Piercing + scr_buff_param("Spell_Armor_Piercing"), 0, 100);
                Bodypart_Damage = bBodypart_Damage + scr_buff_param("Bodypart_Damage");
                EVS = bEVS + scr_buff_param("EVS");
                CTA = bCTA + scr_buff_param("CTA");
                CRT = clamp(bCRT + scr_buff_param("CRT"), 0, 100);
                FMB = bFMB + scr_buff_param("FMB");
                STL = bSTL + scr_buff_param("STL");
                Savvy = clamp(5 + AGL + scr_buff_param("Savvy"), 0, 100);
                VSN_Bonus = clamp(scr_buff_param("VSN_Bonus"), -75, 100);
                VSN = clamp((bVSN + scr_buff_param("VSN")) * (1 + (VSN_Bonus / 100)), 0, 15);
                currentVSN = clamp(VSN + scr_buff_param("currentVSN"), 0, 15);
                hear_value = clamp(bhear_value + scr_buff_param("HEAR"), 0, 1);
                morale_factor = clamp(bmorale_factor + scr_buff_param("Morale_Factor"), 0, 200);
                Hit_Chance = clamp(bHit_Chance + scr_buff_param("Hit_Chance"), 5, 150);
                Spell_Hit_Chance = clamp(bSpell_Hit_Chance + scr_buff_param("Spell_Hit_Chance"), 5, 125);
                Magic_Power = clamp(bMagic_Power + scr_buff_param("Magic_Power"), 25, 300);
                
                if (!arg1)
                {
                    Healing_Received = bHealing_Received + scr_buff_param("Healing_Received");
                    Health_Restoration = clamp(bHealth_Restoration + scr_buff_param("Health_Restoration"), 0, 100);
                    Magic_Resistance = math_round(bMagic_Resistance + scr_buff_param("Magic_Resistance"));
                    Fortitude = clamp(bFortitude + _will + scr_buff_param("Fortitude"), -100, 50);
                    MP_Restoration = clamp(bMP_Restoration + scr_buff_param("MP_Restoration"), 0, 100);
                    Backfire_Damage_Change = clamp(scr_buff_param("Backfire_Damage_Change"), -200, 200);
                    Miracle_Chance = clamp(bMiracle_Chance + scr_buff_param("Miracle_Chance"), 0, 100);
                    Miracle_Power = clamp(125 + scr_buff_param("Miracle_Power"), 125, 250);
                    Miscast_Chance = clamp(bMiscast_Chance + scr_buff_param("Miscast_Chance"), -200, 100);
                    scr_painlimit(isPlayer);
                    Pain_Change = scr_buff_param("Pain_Change");
                    Pain_K = 1;
                    Lifesteal = bLifesteal + scr_buff_param("Lifesteal");
                    Manasteal = bManasteal + scr_buff_param("Manasteal");
                    Damage_Received = clamp(bDamage_Received + scr_buff_param("Damage_Received"), 25, 200);
                    Damage_Returned = clamp(bDamage_Returned + scr_buff_param("Damage_Returned"), 0, 100);
                    Pyromantic_Power = scr_buff_param("Pyromantic_Power") + bPyromantic_Power;
                    Geomantic_Power = scr_buff_param("Geomantic_Power") + bGeomantic_Power;
                    Venomantic_Power = scr_buff_param("Venomantic_Power") + bVenomantic_Power;
                    Cryomantic_Power = scr_buff_param("Cryomantic_Power") + bCryomantic_Power;
                    Electromantic_Power = scr_buff_param("Electromantic_Power") + bElectromantic_Power;
                    Arcanistic_Power = scr_buff_param("Arcanistic_Power") + bArcanistic_Power;
                    Astromantic_Power = scr_buff_param("Astromantic_Power") + bAstromantic_Power;
                    Psimantic_Power = scr_buff_param("Psimantic_Power") + bPsimantic_Power;
                    var _cooldown_reduction_mod = 0;
                    
                    if (!scr_passive_skill_is_open(268))
                        _cooldown_reduction_mod = scr_buff_param("Cooldown_Reduction");
                    
                    Cooldown_Reduction = clamp(bCooldown_Reduction + _cooldown_reduction_mod, 25, 200);
                    Spells_Energy_Cost = clamp(bSpells_Energy_Cost + scr_buff_param("Spells_Energy_Cost"), -75, 200);
                    Skills_Energy_Cost = clamp(bSkills_Energy_Cost + scr_buff_param("Skills_Energy_Cost"), -75, 200);
                    Abilities_Energy_Cost = clamp(bAbilities_Energy_Cost + scr_buff_param("Abilities_Energy_Cost"), 25, 300);
                    var _resistance_max = 300;
                    Pain_Resistance = clamp(bPain_Resistance + scr_buff_param("Pain_Resistance"), -200, _resistance_max);
                    Physical_Resistance = clamp(bPhysical_Resistance + scr_buff_param("Physical_Resistance"), -200, _resistance_max);
                    Nature_Resistance = clamp(bNature_Resistance + scr_buff_param("Nature_Resistance"), -200, _resistance_max);
                    Fire_Resistance_RAW = clamp(bFire_Resistance + scr_buff_param("Fire_Resistance"), -200, _resistance_max);
                    Frost_Resistance_RAW = clamp(bFrost_Resistance + scr_buff_param("Frost_Resistance"), -200, _resistance_max);
                    Shock_Resistance_RAW = clamp(bShock_Resistance + scr_buff_param("Shock_Resistance"), -200, _resistance_max);
                    Caustic_Resistance_RAW = clamp(bCaustic_Resistance + scr_buff_param("Caustic_Resistance"), -200, _resistance_max);
                    Fire_Resistance = clamp(Fire_Resistance_RAW + Nature_Resistance, -200, _resistance_max);
                    Frost_Resistance = clamp(Frost_Resistance_RAW + Nature_Resistance, -200, _resistance_max);
                    Shock_Resistance = clamp(Shock_Resistance_RAW + Nature_Resistance, -200, _resistance_max);
                    Caustic_Resistance = clamp(Caustic_Resistance_RAW + Nature_Resistance, -200, _resistance_max);
                    
                    if (Poison_Immunity)
                    {
                        Poison_Resistance = _resistance_max;
                        Poison_Resistance_RAW = _resistance_max;
                    }
                    else
                    {
                        Poison_Resistance = clamp(bPoison_Resistance + scr_buff_param("Poison_Resistance"), -200, _resistance_max);
                        Poison_Resistance_RAW = Poison_Resistance;
                    }
                    
                    Slashing_Resistance_RAW = clamp(bSlashing_Resistance + scr_buff_param("Slashing_Resistance"), -200, _resistance_max);
                    Piercing_Resistance_RAW = clamp(bPiercing_Resistance + scr_buff_param("Piercing_Resistance"), -200, _resistance_max);
                    Blunt_Resistance_RAW = clamp(bBlunt_Resistance + scr_buff_param("Blunt_Resistance"), -200, _resistance_max);
                    Rending_Resistance_RAW = clamp(bRending_Resistance + scr_buff_param("Rending_Resistance"), -200, _resistance_max);
                    Slashing_Resistance = clamp(Slashing_Resistance_RAW + Physical_Resistance, -200, _resistance_max);
                    Piercing_Resistance = clamp(Piercing_Resistance_RAW + Physical_Resistance, -200, _resistance_max);
                    Blunt_Resistance = clamp(Blunt_Resistance_RAW + Physical_Resistance, -200, _resistance_max);
                    Rending_Resistance = clamp(Rending_Resistance_RAW + Physical_Resistance, -200, _resistance_max);
                    Arcane_Resistance_RAW = clamp(bArcane_Resistance + scr_buff_param("Arcane_Resistance"), -200, _resistance_max);
                    Unholy_Resistance_RAW = clamp(bUnholy_Resistance + scr_buff_param("Unholy_Resistance"), -200, _resistance_max);
                    Sacred_Resistance_RAW = clamp(bSacred_Resistance + scr_buff_param("Sacred_Resistance"), -200, _resistance_max);
                    Psionic_Resistance_RAW = clamp(bPsionic_Resistance + scr_buff_param("Psionic_Resistance"), -200, _resistance_max);
                    Arcane_Resistance = clamp(Arcane_Resistance_RAW + Magic_Resistance, -200, _resistance_max);
                    Unholy_Resistance = clamp(Unholy_Resistance_RAW + Magic_Resistance, -200, _resistance_max);
                    Sacred_Resistance = clamp(Sacred_Resistance_RAW + Magic_Resistance, -200, _resistance_max);
                    Psionic_Resistance = clamp(Psionic_Resistance_RAW + Magic_Resistance, -200, _resistance_max);
                    Knockback_Resistance = _resistance_max;
                    Bleeding_Resistance = _resistance_max;
                    Stun_Resistance = _resistance_max;
                    Knockback_Resistance = clamp(bKnockback_Resistance + scr_buff_param("Knockback_Resistance"), -100, _resistance_max);
                    Stun_Resistance = clamp(bStun_Resistance + scr_buff_param("Stun_Resistance"), -100, _resistance_max);
                    
                    if (!Bleeding_Immunity)
                        Bleeding_Resistance = clamp(bBleeding_Resistance + scr_buff_param("Bleeding_Resistance"), -100, _resistance_max);
                    
                    if (object_is_ancestor(object_index, o_Hive))
                    {
                        Knockback_Resistance = _resistance_max;
                        Knockback_Immunity = true;
                    }
                }
                
                Armor_Damage = clamp(bArmor_Damage + scr_buff_param("Armor_Damage"), 0, 300);
                Bodypart_Damage = clamp(bBodypart_Damage + scr_buff_param("Bodypart_Damage"), 0, 250);
                Bleeding_Chance = clamp(bBleeding_Chance + scr_buff_param("Bleeding_Chance"), 0, 100);
                Daze_Chance = clamp(bDaze_Chance + scr_buff_param("Daze_Chance"), 0, 100);
                Stun_Chance = clamp(bStun_Chance + scr_buff_param("Stun_Chance"), 0, 100);
                Immob_Chance = clamp(bImmob_Chance + scr_buff_param("Immob_Chance"), 0, 100);
                Knockback_Chance = clamp(bKnockback_Chance + scr_buff_param("Knockback_Chance"), 0, 100);
                Stagger_Chance = clamp(bStagger_Chance + scr_buff_param("Stagger_Chance"), 0, 100);
                scr_enemy_damage_load();
            }
            else
            {
                var relation = HP / max_hp;
                max_hp = math_round(bHP + scr_buff_param("max_hp"));
                max_hp = math_round(max_hp);
                HP = math_round(max_hp * relation);
                Health_Threshold = clamp(100 - scr_Health_Threshold_calc(isPlayer), 0, 100);
                var _hpChange = (max_hp * Health_Threshold) / 100;
                
                if (HP > _hpChange)
                    HP = math_round(_hpChange);
                
                if (max_mp != 0 && bMP != 0)
                {
                    var _relat = MP / max_mp;
                    
                    if (!is_real(_relat))
                        _relat = 1;
                    
                    max_mp = max(1, math_round(bMP + scr_buff_param("max_hp")));
                    MP = math_round(max_mp * _relat);
                    var _mpChange = (max_mp * Max_Energy_Threshold) / 100;
                    
                    if (MP > _mpChange)
                        MP = _mpChange;
                    
                    MP = math_round(MP);
                }
            }
        }
    }
    
    if (arg0 == 3804 || arg0 == 5376 || isPlayer)
    {
        with (o_player)
        {
            if (HP < 1)
                return false;
            
            scr_player_buff_buffer();
            LVL = scr_atr("LVL");
            STR = clamp(scr_FullAtr("STR"), 5, 30);
            AGL = clamp(scr_FullAtr("AGL"), 5, 30);
            PRC = clamp(scr_FullAtr("PRC"), 5, 30);
            Vitality = clamp(scr_FullAtr("Vitality"), 5, 30);
            WIL = clamp(scr_FullAtr("WIL"), 5, 30);
            var _bonusAGL = (AGL >= 15) + (AGL >= 20) + (AGL >= 25) + (AGL >= 30);
            var _bonusPRC = (PRC >= 15) + (PRC >= 20) + (PRC >= 25) + (PRC >= 30);
            var _bonusVIT = (Vitality >= 15) + (Vitality >= 20) + (Vitality >= 25) + (Vitality >= 30);
            var _bonusWIL = (WIL >= 15) + (WIL >= 20) + (WIL >= 25) + (WIL >= 30);
            
            if ((!scr_is_weapon_type_shooting() && scr_inv_param("DMG")) || scr_inv_param("Block_Power"))
            {
                PRR = clamp(-15 + (STR * 1.5) + scr_inv_buff_atr("PRR"), 0, 100);
                var _type = "shield";
                var kWeapon = 0;
                
                if (instance_exists(o_inv_right_hand.children) && o_inv_right_hand.children.equipped)
                    _type = o_inv_right_hand.children.type;
                
                if (instance_exists(o_inv_left_hand.children) && _type == "shield")
                {
                    if (o_inv_left_hand.children.equipped)
                        _type = o_inv_left_hand.children.type;
                }
                
                switch (_type)
                {
                    case "mace":
                        kWeapon = 0.75;
                        break;
                    
                    case "axe":
                        kWeapon = 0.75;
                        break;
                    
                    case "sword":
                        kWeapon = 1.1;
                        break;
                    
                    case "dagger":
                        kWeapon = 0.5;
                        break;
                    
                    case "2hsword":
                        kWeapon = 1.25;
                        break;
                    
                    case "2hStaff":
                        kWeapon = 0.9;
                        break;
                    
                    case "spear":
                        kWeapon = 1;
                        break;
                    
                    case "2haxe":
                        kWeapon = 0.85;
                        break;
                    
                    case "2hmace":
                        kWeapon = 0.9;
                        break;
                }
                
                Block_PowerMax = (((STR * kWeapon) + scr_inv_buff_atr("Block_Power")) * (100 + scr_inv_buff_atr("BlockPowerBonus"))) / 100;
                Block_PowerMax = max(Block_PowerMax, 0);
                Block_Power = math_round(Block_PowerMax * Block_RecoveryStatus);
                Block_Recovery = clamp(scr_inv_buff_atr("Block_Recovery") + 5 + (_bonusVIT * 5), 1, 100);
            }
            else
            {
                PRR = 0;
                Block_Power = 0;
                Block_PowerMax = 0;
                Block_Recovery = 0;
            }
            
            EVS = clamp(1 + scr_atr("bEVS") + scr_inv_buff_atr("EVS") + (_bonusAGL * 5), -25, 125);
            CTA = clamp(-14 + (1.5 * AGL) + scr_inv_buff_atr("CTA"), 0, 100);
            STL = clamp(scr_inv_buff_atr("STL"), -100, 100);
            Savvy = clamp(50 + scr_atr("bSavvy") + scr_inv_buff_atr("Savvy"), 0, 100);
            VSN_Bonus = clamp(scr_buff_param("VSN_Bonus"), -75, 100);
            var _buff_vsn = scr_buff_param("VSN") + scr_atr("bVSN");
            VSN = clamp(math_round((((bVSN * (1 + (0.05 * _bonusPRC))) + _buff_vsn) * (1 + (VSN_Bonus / 100))) + scr_inv_param("VSN")), 1, 15);
            currentVSN = clamp(VSN + scr_buff_param("currentVSN"), 1, 15);
            Bonus_Range = math_round(scr_inv_buff_atr("Bonus_Range") + (_bonusPRC * 5));
            MP_turn = scr_buff_param("MP_turn");
            HP_turn = scr_buff_param("HP_turn");
            var relation = HP / max_hp;
            max_hp = math_round(100 + scr_inv_param("HP") + scr_inv_param("max_hp") + scr_buff_param("max_hp") + (_bonusVIT * 15));
            Health_Threshold = clamp(100 - scr_Health_Threshold_calc(isPlayer), 0, 100);
            HP = max_hp * relation;
            var _hpChange = (max_hp * Health_Threshold) / 100;
            
            if (HP > _hpChange)
                HP = _hpChange;
            
            HP = max(1, math_round(HP));
            Healing_Received = clamp(100 + scr_inv_buff_atr("Healing_Received"), 0, 200);
            Toxicity_Resistance = clamp(scr_inv_buff_atr("Toxicity_Resistance"), -100, 100);
            Immunity = clamp(scr_atr("Immunity"), 0, 125);
            Immunity_Influence = clamp(scr_inv_buff_atr("Immunity_Influence"), 1, 10);
            Health_Restoration = clamp(10 + scr_inv_buff_atr("Health_Restoration"), 0, 100);
            var _relat = MP / max_mp;
            max_mp = max(math_round(60 + (Vitality * 4) + scr_atr("bMp") + scr_inv_buff_atr("MP") + scr_inv_buff_atr("max_mp")), 1);
            Max_Energy_Threshold = clamp((100 + scr_inv_buff_atr("Max_Energy_Threshold")) - (0.5 * scr_atr("Fatigue")), 0, 100);
            MP = max_mp * _relat;
            var _mpChange = (max_mp * Max_Energy_Threshold) / 100;
            
            if (MP > _mpChange)
                MP = _mpChange;
            
            MP = math_round(MP);
            MP_Restoration = clamp(scr_inv_buff_atr("MP_Restoration") + (Vitality * 2), 0, 100);
            scr_characterStatsUpdateMin("healthLowest", (HP / max_hp) * 100);
            Fortitude = clamp(scr_inv_buff_atr("Fortitude") + (_bonusWIL * 7.5), -100, 50);
            var _weight = 0;
            
            with (o_inv_weapon_slot)
            {
                with (children)
                {
                    if (Weight == "Light")
                        _weight += 0.25;
                    else if (Weight == "Medium")
                        _weight += 0.5;
                    else if (Weight == "Heavy")
                        _weight += 1;
                }
            }
            
            var _costWill = 115 + (WIL * -1.5);
            Spells_Energy_Cost = clamp(scr_inv_buff_atr("Spells_Energy_Cost"), -75, 200);
            Skills_Energy_Cost = clamp(scr_inv_buff_atr("Skills_Energy_Cost"), -75, 200);
            Abilities_Energy_Cost = clamp(_costWill + scr_inv_buff_atr("Abilities_Energy_Cost"), 25, 300);
            Cooldown_Reduction = clamp(_costWill + scr_inv_buff_atr("Cooldown_Reduction"), 25, 200);
            Pain_Resistance = clamp(scr_inv_buff_atr("Pain_Resistance") + (_bonusWIL * 7.5), -100, 100);
            Swimming_Cost = clamp(2 + _weight + scr_inv_buff_atr("Swimming_Cost"), 0, 100);
            scr_atr_calc_combat();
            scr_def_calc(isPlayer);
            range = math_round(max(1, ceil(scr_inv_param("Range"))) * ((100 + Bonus_Range) / 100));
            
            if (!scr_is_weapon_type_shooting())
                range = 1;
            
            with (o_skill_attack_mode_shot)
            {
                event_user(7);
                
                if (is_activate)
                {
                    with (o_aoe_range)
                    {
                        if (scr_tile_distance(id, 5376) > other.range)
                            instance_destroy();
                    }
                }
            }
            
            melee_range = 1;
            Damage_Returned = clamp(scr_inv_buff_atr("Damage_Returned"), 0, 100);
            Hunger_Resistance = clamp(bHunger_Resistance + scr_inv_buff_atr("Hunger_Resistance"), -100, 100);
            Damage_Received = clamp((100 + scr_inv_buff_atr("Damage_Received")) - (10 * scr_check_item_inventory(5396)), 25, 200);
            Noise_Produced = clamp(100 + scr_inv_buff_atr("Noise_Produced"), 25, 200);
            Backfire_Damage = clamp(scr_atr("Backfire_Damage") + scr_inv_buff_atr("Backfire_Damage"), 0, 200);
            Backfire_Damage_Change = clamp(scr_inv_buff_atr("Backfire_Damage_Change"), -200, 200);
            Miracle_Chance = clamp(5 + (_bonusPRC * 5) + scr_FullAtr("Miracle_Chance"), 0, 100);
            Miracle_Power = clamp(125 + scr_inv_buff_atr("Miracle_Power"), 125, 250);
            Miscast_Chance = clamp((35 - (1.5 * AGL)) + scr_inv_buff_atr("Miscast_Chance"), -200, 100);
            scr_painlimit(isPlayer);
            Pain_Change = scr_inv_buff_atr("Pain_Change");
            Fatigue_Change = scr_buff_param("Fatigue_Change");
            Toxicity_Change = clamp(scr_inv_buff_atr("Toxicity_Change"), -100, 100);
            Immunity_Change = clamp(scr_inv_buff_atr("Immunity_Change"), -100, 100);
            Hunger_Change = scr_inv_buff_atr("Hunger_Change");
            Thirst_Change = scr_inv_buff_atr("Thirst_Change");
            Sanity_Change = scr_inv_buff_atr("Sanity_Change");
            Morale_Change = scr_inv_buff_atr("Morale_Change");
            Temporary_Morale = scr_inv_buff_atr("MoraleTemporary");
            var _fatigue_gain = 0;
            var _received_xp = 0;
            
            if (scr_caravanUpgradeIsOpen("Incense"))
            {
                if (scr_atr("Morale") > 50)
                    _fatigue_gain += 5;
                
                if (scr_atr("Sanity") > 50)
                    _received_xp += 5;
            }
            
            if (scr_caravanUpgradeIsOpen("Dummy"))
                _received_xp += 3;
            
            var _bFatigueGain = scr_atr("Fatigue_Gain");
            
            if (__is_undefined(_bFatigueGain))
                _bFatigueGain = 0;
            
            Fatigue_Gain = clamp(_bFatigueGain + scr_inv_buff_atr("Fatigue_Gain") + _fatigue_gain, -100, 100);
            Crit_Avoid = clamp(bCrit_Avoid + scr_inv_buff_atr("Crit_Avoid"), -20, 100);
            Received_XP = clamp(scr_FullAtr("Received_XP") + _received_xp, 25, 200);
            ReputationGainGlobal = 100 + scr_FullAtr("ReputationGainGlobal");
            ReputationGainContract = scr_FullAtr("ReputationGainContract");
            Physical_Resistance = scr_inv_buff_param_ext("Physical_Resistance");
            
            if (variable_global_exists("extra_back_slot_id") && instance_exists(global.extra_back_slot_id))
            {
                var _counted_back_id = -4;
                
                with (o_inv_back)
                {
                    if (_counted_back_id == -4 && instance_exists(children))
                    {
                        var _has_stat = false;
                        
                        with (children)
                        {
                            if (equipped && ds_exists(data, ds_type_map))
                            {
                                var _check = ds_map_find_value(data, "Physical_Resistance");
                                
                                if (!__is_undefined(_check))
                                    _has_stat = true;
                            }
                        }
                        
                        if (_has_stat)
                            _counted_back_id = id;
                    }
                }
                
                var _extra_back_value = 0;
                
                with (o_inv_back)
                {
                    if (id != _counted_back_id && instance_exists(children))
                    {
                        with (children)
                        {
                            if (equipped && ds_exists(data, ds_type_map))
                            {
                                var _raw = ds_map_find_value(data, "Physical_Resistance");
                                
                                if (!__is_undefined(_raw))
                                {
                                    var _v = scr_real_lite(_raw);
                                    
                                    if (_v > 0)
                                        _v -= ds_map_find_value_ext(crash_value_map, "Physical_Resistance", 0);
                                    
                                    if (_v != 0)
                                    {
                                        _extra_back_value += _v;
                                        scr_add_atr_source("Physical_Resistance", _v, -4, ds_map_find_value(data, "Name"));
                                    }
                                }
                            }
                        }
                    }
                }
                
                Physical_Resistance = clamp(Physical_Resistance + _extra_back_value, -200, 75);
            }
            
            Physical_Resistance_Head = clamp(scr_inv_param_slot("Physical_Resistance", 4790) + Physical_Resistance, -200, 75);
            Physical_Resistance_Tors = clamp(scr_inv_param_slot("Physical_Resistance", 4784) + Physical_Resistance, -200, 75);
            Physical_Resistance_Hands = clamp(scr_inv_param_slot("Physical_Resistance", 4787) + Physical_Resistance, -200, 75);
            Physical_Resistance_Legs = clamp(scr_inv_param_slot("Physical_Resistance", 4786) + Physical_Resistance, -200, 75);
            Nature_Resistance = scr_inv_buff_param_ext("Nature_Resistance");
            
            if (variable_global_exists("extra_back_slot_id") && instance_exists(global.extra_back_slot_id))
            {
                var _counted_back_id = -4;
                
                with (o_inv_back)
                {
                    if (_counted_back_id == -4 && instance_exists(children))
                    {
                        var _has_stat = false;
                        
                        with (children)
                        {
                            if (equipped && ds_exists(data, ds_type_map))
                            {
                                var _check = ds_map_find_value(data, "Nature_Resistance");
                                
                                if (!__is_undefined(_check))
                                    _has_stat = true;
                            }
                        }
                        
                        if (_has_stat)
                            _counted_back_id = id;
                    }
                }
                
                var _extra_back_value = 0;
                
                with (o_inv_back)
                {
                    if (id != _counted_back_id && instance_exists(children))
                    {
                        with (children)
                        {
                            if (equipped && ds_exists(data, ds_type_map))
                            {
                                var _raw = ds_map_find_value(data, "Nature_Resistance");
                                
                                if (!__is_undefined(_raw))
                                {
                                    var _v = scr_real_lite(_raw);
                                    
                                    if (_v > 0)
                                        _v -= ds_map_find_value_ext(crash_value_map, "Nature_Resistance", 0);
                                    
                                    if (_v != 0)
                                    {
                                        _extra_back_value += _v;
                                        scr_add_atr_source("Nature_Resistance", _v, -4, ds_map_find_value(data, "Name"));
                                    }
                                }
                            }
                        }
                    }
                }
                
                Nature_Resistance = clamp(Nature_Resistance + _extra_back_value, -200, 75);
            }
            
            Nature_Resistance_Head = clamp(scr_inv_param_slot("Nature_Resistance", 4790) + Nature_Resistance, -200, 75);
            Nature_Resistance_Tors = clamp(scr_inv_param_slot("Nature_Resistance", 4784) + Nature_Resistance, -200, 75);
            Nature_Resistance_Hands = clamp(scr_inv_param_slot("Nature_Resistance", 4787) + Nature_Resistance, -200, 75);
            Nature_Resistance_Legs = clamp(scr_inv_param_slot("Nature_Resistance", 4786) + Nature_Resistance, -200, 75);
            Magic_Resistance = scr_inv_buff_param_ext("Magic_Resistance");
            
            if (variable_global_exists("extra_back_slot_id") && instance_exists(global.extra_back_slot_id))
            {
                var _counted_back_id = -4;
                
                with (o_inv_back)
                {
                    if (_counted_back_id == -4 && instance_exists(children))
                    {
                        var _has_stat = false;
                        
                        with (children)
                        {
                            if (equipped && ds_exists(data, ds_type_map))
                            {
                                var _check = ds_map_find_value(data, "Magic_Resistance");
                                
                                if (!__is_undefined(_check))
                                    _has_stat = true;
                            }
                        }
                        
                        if (_has_stat)
                            _counted_back_id = id;
                    }
                }
                
                var _extra_back_value = 0;
                
                with (o_inv_back)
                {
                    if (id != _counted_back_id && instance_exists(children))
                    {
                        with (children)
                        {
                            if (equipped && ds_exists(data, ds_type_map))
                            {
                                var _raw = ds_map_find_value(data, "Magic_Resistance");
                                
                                if (!__is_undefined(_raw))
                                {
                                    var _v = scr_real_lite(_raw);
                                    
                                    if (_v > 0)
                                        _v -= ds_map_find_value_ext(crash_value_map, "Magic_Resistance", 0);
                                    
                                    if (_v != 0)
                                    {
                                        _extra_back_value += _v;
                                        scr_add_atr_source("Magic_Resistance", _v, -4, ds_map_find_value(data, "Name"));
                                    }
                                }
                            }
                        }
                    }
                }
                
                Magic_Resistance = clamp(Magic_Resistance + _extra_back_value, -200, 75);
            }
            
            Magic_Resistance_Head = clamp(scr_inv_param_slot("Magic_Resistance", 4790) + Magic_Resistance, -200, 75);
            Magic_Resistance_Tors = clamp(scr_inv_param_slot("Magic_Resistance", 4784) + Magic_Resistance, -200, 75);
            Magic_Resistance_Hands = clamp(scr_inv_param_slot("Magic_Resistance", 4787) + Magic_Resistance, -200, 75);
            Magic_Resistance_Legs = clamp(scr_inv_param_slot("Magic_Resistance", 4786) + Magic_Resistance, -200, 75);
            scr_resistance_calc("Fire_Resistance", "Nature_Resistance");
            scr_resistance_calc("Frost_Resistance", "Nature_Resistance");
            scr_resistance_calc("Shock_Resistance", "Nature_Resistance");
            scr_resistance_calc("Caustic_Resistance", "Nature_Resistance");
            scr_resistance_calc("Poison_Resistance", "Nature_Resistance");
            scr_resistance_calc("Slashing_Resistance", "Physical_Resistance");
            scr_resistance_calc("Piercing_Resistance", "Physical_Resistance");
            scr_resistance_calc("Blunt_Resistance", "Physical_Resistance");
            scr_resistance_calc("Rending_Resistance", "Physical_Resistance");
            scr_resistance_calc("Arcane_Resistance", "Magic_Resistance");
            scr_resistance_calc("Unholy_Resistance", "Magic_Resistance");
            scr_resistance_calc("Sacred_Resistance", "Magic_Resistance");
            scr_resistance_calc("Psionic_Resistance", "Magic_Resistance");
            Bleeding_Resistance = scr_inv_buff_param_ext("Bleeding_Resistance");
            
            if (variable_global_exists("extra_back_slot_id") && instance_exists(global.extra_back_slot_id))
            {
                var _counted_back_id = -4;
                
                with (o_inv_back)
                {
                    if (_counted_back_id == -4 && instance_exists(children))
                    {
                        var _has_stat = false;
                        
                        with (children)
                        {
                            if (equipped && ds_exists(data, ds_type_map))
                            {
                                var _check = ds_map_find_value(data, "Bleeding_Resistance");
                                
                                if (!__is_undefined(_check))
                                    _has_stat = true;
                            }
                        }
                        
                        if (_has_stat)
                            _counted_back_id = id;
                    }
                }
                
                var _extra_back_value = 0;
                
                with (o_inv_back)
                {
                    if (id != _counted_back_id && instance_exists(children))
                    {
                        with (children)
                        {
                            if (equipped && ds_exists(data, ds_type_map))
                            {
                                var _raw = ds_map_find_value(data, "Bleeding_Resistance");
                                
                                if (!__is_undefined(_raw))
                                {
                                    var _v = scr_real_lite(_raw);
                                    
                                    if (_v > 0)
                                        _v -= ds_map_find_value_ext(crash_value_map, "Bleeding_Resistance", 0);
                                    
                                    if (_v != 0)
                                    {
                                        _extra_back_value += _v;
                                        scr_add_atr_source("Bleeding_Resistance", _v, -4, ds_map_find_value(data, "Name"));
                                    }
                                }
                            }
                        }
                    }
                }
                
                Bleeding_Resistance = clamp(Bleeding_Resistance + _extra_back_value, -200, 75);
            }
            
            Bleeding_Resistance_Head = clamp(scr_inv_param_slot("Bleeding_Resistance", 4790) + Bleeding_Resistance + scr_buff_param("Bleeding_Resistance_Head"), -100, 80);
            Bleeding_Resistance_Tors = clamp(scr_inv_param_slot("Bleeding_Resistance", 4784) + Bleeding_Resistance + scr_buff_param("Bleeding_Resistance_Tors"), -100, 80);
            Bleeding_Resistance_Hands = clamp(scr_inv_param_slot("Bleeding_Resistance", 4787) + Bleeding_Resistance + scr_buff_param("Bleeding_Resistance_Hands"), -100, 80);
            Bleeding_Resistance_Legs = clamp(scr_inv_param_slot("Bleeding_Resistance", 4786) + Bleeding_Resistance + scr_buff_param("Bleeding_Resistance_Legs"), -100, 80);
            Knockback_Resistance = clamp(scr_inv_buff_atr("Knockback_Resistance") + (_bonusAGL * 7.5), -100, 85);
            Stun_Resistance = clamp(scr_inv_buff_atr("Stun_Resistance") + (_bonusVIT * 7.5), -100, 85);
            Pyromantic_Power = scr_inv_buff_atr("Pyromantic_Power");
            Geomantic_Power = scr_inv_buff_atr("Geomantic_Power");
            Venomantic_Power = scr_inv_buff_atr("Venomantic_Power");
            Cryomantic_Power = scr_inv_buff_atr("Cryomantic_Power");
            Electromantic_Power = scr_inv_buff_atr("Electromantic_Power");
            Arcanistic_Power = scr_inv_buff_atr("Arcanistic_Power");
            Astromantic_Power = scr_inv_buff_atr("Astromantic_Power");
            Psimantic_Power = scr_inv_buff_atr("Psimantic_Power");
            Pyromantic_Miscast_Chance = scr_inv_buff_atr("Pyromantic_Miscast_Chance");
            Geomantic_Miscast_Chance = scr_inv_buff_atr("Geomantic_Miscast_Chance");
            Venomantic_Miscast_Chance = scr_inv_buff_atr("Venomantic_Miscast_Chance");
            Cryomantic_Miscast_Chance = scr_inv_buff_atr("Cryomantic_Miscast_Chance");
            Electromantic_Miscast_Chance = scr_inv_buff_atr("Electromantic_Miscast_Chance");
            Arcanistic_Miscast_Chance = scr_inv_buff_atr("Arcanistic_Miscast_Chance");
            Astromantic_Miscast_Chance = scr_inv_buff_atr("Astromantic_Miscast_Chance");
            Psimantic_Miscast_Chance = scr_inv_buff_atr("Psimantic_Miscast_Chance");
            isCrossbowman = false;
            isSlingman = false;
            ranged_skill_learned = global.open_ranged_skill;
            Charge_Distance = scr_buff_param("Charge_Distance");
            Arcanistic_Distance = scr_buff_param("Arcanistic_Distance");
            Daze_Chance_Multiplier = max(1, scr_inv_param("Daze_Chance_Multiplier"));
            Stun_Chance_Multiplier = max(1, scr_inv_param("Stun_Chance_Multiplier"));
            Stagger_Chance_Multiplier = max(1, scr_inv_param("Stun_Chance_Multiplier"));
            
            with (o_inv_weapon_slot)
            {
                if (instance_exists(children))
                {
                    if (children.isCrossbow)
                        other.isCrossbowman = true;
                    else if (children.isSling)
                        other.isSlingman = true;
                }
            }
            
            Pain_K = 1;
            Sword_Duration_Resistance = 1 - scr_buff_param("Sword_Duration_Resistance");
            Duration_Resistance = 1 - scr_buff_param("Duration_Resistance");
            var _avoid = 1;
            
            if (instance_exists(o_pass_skill_lightning_reflexes) && o_pass_skill_lightning_reflexes.is_open)
                _avoid = 2;
            
            Avoiding_Trap = (5 + EVS + scr_buff_param("Avoiding_Trap")) * _avoid;
            Trade_Favorability = scr_buff_param("Trade_Favorability");
            scr_gold_count();
        }
    }
}

function scr_def_calc(arg0)
{
    if (arg0)
    {
        DEF = max(0, 0 + scr_buff_param("DEF"));
        Head_DEF = scr_inv_param_slot("DEF", 4790) + DEF + scr_buff_param("Head_DEF");
        Body_DEF = scr_inv_param_slot("DEF", 4784) + DEF + scr_buff_param("Body_DEF");
        Arms_DEF = scr_inv_param_slot("DEF", 4787) + DEF + scr_buff_param("Arms_DEF");
        Legs_DEF = scr_inv_param_slot("DEF", 4786) + DEF + scr_buff_param("Legs_DEF");
    }
    else
    {
        var _ArmorDurabilityNormalized = ArmorDurability / 100;
        Head_DEF = (bHead_DEF * _ArmorDurabilityNormalized) + scr_enemy_buff_param("Head_DEF");
        Body_DEF = (bBody_DEF * _ArmorDurabilityNormalized) + scr_enemy_buff_param("Body_DEF");
        Arms_DEF = (bArms_DEF * _ArmorDurabilityNormalized) + scr_enemy_buff_param("Arms_DEF");
        Legs_DEF = (bLegs_DEF * _ArmorDurabilityNormalized) + scr_enemy_buff_param("Legs_DEF");
    }
}

function scr_resistance_calc(arg0, arg1)
{
    var _general_resistance = scr_inv_buff_param_ext(arg0);
    variable_instance_set(id, arg0, _general_resistance);
    var _head_resistance = clamp(scr_inv_param_slot(arg0, 4790) + _general_resistance, -200, 75);
    var _tors_resistance = clamp(scr_inv_param_slot(arg0, 4784) + _general_resistance, -200, 75);
    var _hands_resistance = clamp(scr_inv_param_slot(arg0, 4787) + _general_resistance, -200, 75);
    var _legs_resistance = clamp(scr_inv_param_slot(arg0, 4786) + _general_resistance, -200, 75);
    variable_instance_set(id, arg0 + "_Head_RAW", _head_resistance);
    variable_instance_set(id, arg0 + "_Tors_RAW", _tors_resistance);
    variable_instance_set(id, arg0 + "_Hands_RAW", _hands_resistance);
    variable_instance_set(id, arg0 + "_Legs_RAW", _legs_resistance);
    var _additional_resistance_head = variable_instance_get(id, arg1 + "_Head");
    var _additional_resistance_tors = variable_instance_get(id, arg1 + "_Tors");
    var _additional_resistance_hands = variable_instance_get(id, arg1 + "_Hands");
    var _additional_resistance_legs = variable_instance_get(id, arg1 + "_Legs");
    variable_instance_set(id, arg0 + "_Head", clamp(_head_resistance + _additional_resistance_head, -200, 75));
    variable_instance_set(id, arg0 + "_Tors", clamp(_tors_resistance + _additional_resistance_tors, -200, 75));
    variable_instance_set(id, arg0 + "_Hands", clamp(_hands_resistance + _additional_resistance_hands, -200, 75));
    variable_instance_set(id, arg0 + "_Legs", clamp(_legs_resistance + _additional_resistance_legs, -200, 75));
}

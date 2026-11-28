function scr_damage_calculation(arg0, arg1, arg2, arg3 = "NA", arg4 = false, arg5 = id, arg6 = true, arg7 = false, arg8 = true)
{
    var _is_unit_target = object_is_ancestor(arg0.object_index, o_unit);
    var _is_unit = object_is_ancestor(object_index, o_unit);
    var _WD = Weapon_Damage / 100;
    var _MagPow = Magic_Power / 100;
    var _isPlayerTarget = is_player(arg0);
    var _isPlayer = is_player();
    var _last_skill_is_fire = false;
    var _id = id;
    _tmpBlockReduction = 0;
    
    if (_is_unit_target)
    {
        with (arg0)
        {
            if (!_isPlayerTarget && isFakeMob)
            {
                diss = 0;
                scr_fakeEnemyDestroy(true, true);
                return 0;
            }
        }
    }
    
    if (!_isPlayer && variable_instance_exists(id, "owner") && instance_exists(owner))
    {
        with (owner)
        {
            _isPlayer = is_player();
            arg5 = id;
            
            if (_isPlayer)
            {
                if (instance_exists(last_skill) && object_is_ancestor(last_skill.object_index, o_skill_pyromancy))
                    _last_skill_is_fire = true;
            }
        }
    }
    
    var _dmg_type = "Blunt_Damage";
    
    if (_isPlayer)
    {
        var inv_dmg = scr_inv_param("DMG");
        
        if (inv_dmg == 0)
            _WD = 1;
    }
    else
    {
        if (_is_unit && isGround == -1)
        {
            scr_enemy_damage_reset();
            DMG = 1.2000000000000002 * STR;
            Blunt_Damage = DMG;
            _dmg_type = DamageType;
            DamageType = "Blunt_Damage";
            _WD = 1;
        }
        
        if (_isPlayerTarget)
        {
            var _enemy_weapon = "";
            
            if (_is_unit)
                _enemy_weapon = weapon;
            
            with (arg0)
                noise_enemy_weapon = _enemy_weapon;
        }
    }
    
    if (_is_unit_target)
    {
        with (scr_instance_exists_in_list(4, arg0.buffs))
        {
            if (!is_execute)
            {
                arg1 = 0;
                _MagPow = 0;
                is_execute = true;
            }
        }
        
        with (scr_instance_exists_in_list(1568, arg0.buffs))
        {
            if (can_work)
            {
                scr_damage_init();
                Slashing_Damage = _id.Slashing_Damage;
                Piercing_Damage = _id.Piercing_Damage;
                Blunt_Damage = _id.Blunt_Damage;
                Rending_Damage = _id.Rending_Damage;
                Unholy_Damage = _id.Unholy_Damage;
                Sacred_Damage = _id.Sacred_Damage;
                Psionic_Damage = _id.Psionic_Damage;
                Arcane_Damage = _id.Arcane_Damage;
                Fire_Damage = _id.Fire_Damage;
                Frost_Damage = _id.Frost_Damage;
                Caustic_Damage = _id.Caustic_Damage;
                Poison_Damage = _id.Poison_Damage;
                Shock_Damage = _id.Shock_Damage;
                Magic_Power = _id.Magic_Power;
                Weapon_Damage = _id.Weapon_Damage;
                Armor_Piercing = _id.Armor_Piercing;
                Spell_Armor_Piercing = _id.Spell_Armor_Piercing;
                Bodypart_Damage = _id.Bodypart_Damage;
                arg1 = 0;
                _MagPow = 0;
            }
        }
        
        if (scr_instance_exists_in_list(361, arg0.buffs))
        {
            var _arcane_damage = Arcane_Damage;
            scr_enemy_damage_reset();
            Arcane_Damage = _arcane_damage;
        }
    }
    
    var _AllDamage = arg1 * (((Slashing_Damage + Piercing_Damage + Blunt_Damage + Rending_Damage) * _WD) + ((Unholy_Damage + Sacred_Damage + Psionic_Damage + Arcane_Damage + Fire_Damage + Frost_Damage + Caustic_Damage + Poison_Damage + Shock_Damage) * _MagPow));
    
    if (!_isPlayer)
        global.AllDamage += _AllDamage;
    
    if (_is_unit_target)
    {
        with (arg0)
        {
            duration_damage = _AllDamage;
            lastDamage = "N/A";
        }
    }
    
    scr_get_body_part_data(arg0, arg3, _isPlayerTarget, _is_unit_target);
    var _received = arg0.Damage_Received / 100;
    
    if (_AllDamage == 0)
        _AllDamage = 1;
    
    var _interAllDmg = _AllDamage;
    var _damageK = _WD * arg1;
    var _interSlashingDmg = Slashing_Damage * _damageK;
    var _interPiercingDmg = Piercing_Damage * _damageK;
    var _interBluntDmg = Blunt_Damage * _damageK;
    var _interRendingDmg = Rending_Damage * _damageK;
    _damageK = arg1 * _MagPow;
    var _interFireDmg = Fire_Damage * _damageK;
    var _interFrostDmg = Frost_Damage * _damageK;
    var _interShockDmg = Shock_Damage * _damageK;
    var _interCausticDmg = Caustic_Damage * _damageK;
    var _interPoisonDmg = Poison_Damage * _damageK;
    var _interUnholyDmg = Unholy_Damage * _damageK;
    var _interArcaneDmg = Arcane_Damage * _damageK;
    var _interPsionicDmg = Psionic_Damage * _damageK;
    var _interSacredDmg = Sacred_Damage * _damageK;
    var _physic_block_reduction, _magic_block_reduction;
    
    if (arg2)
    {
        _kMagic = 1;
        _interSlashingDmg = scr_damage_block_calc(_interSlashingDmg, arg2, _AllDamage, _kMagic);
        _interPiercingDmg = scr_damage_block_calc(_interPiercingDmg, arg2, _AllDamage, _kMagic);
        _interBluntDmg = scr_damage_block_calc(_interBluntDmg, arg2, _AllDamage, _kMagic);
        _interRendingDmg = scr_damage_block_calc(_interRendingDmg, arg2, _AllDamage, _kMagic);
        _physic_block_reduction = _tmpBlockReduction;
        _tmpBlockReduction = 0;
        _kMagic = 0.66;
        _interFireDmg = scr_damage_block_calc(_interFireDmg, arg2, _AllDamage, _kMagic);
        _interFrostDmg = scr_damage_block_calc(_interFrostDmg, arg2, _AllDamage, _kMagic);
        _interShockDmg = scr_damage_block_calc(_interShockDmg, arg2, _AllDamage, _kMagic);
        _interCausticDmg = scr_damage_block_calc(_interCausticDmg, arg2, _AllDamage, _kMagic);
        _interPoisonDmg = scr_damage_block_calc(_interPoisonDmg, arg2, _AllDamage, _kMagic);
        _interUnholyDmg = scr_damage_block_calc(_interUnholyDmg, arg2, _AllDamage, _kMagic);
        _interArcaneDmg = scr_damage_block_calc(_interArcaneDmg, arg2, _AllDamage, _kMagic);
        _interPsionicDmg = scr_damage_block_calc(_interPsionicDmg, arg2, _AllDamage, _kMagic);
        _interSacredDmg = scr_damage_block_calc(_interSacredDmg, arg2, _AllDamage, _kMagic);
        _magic_block_reduction = _tmpBlockReduction;
        _tmpBlockReduction = math_round(_magic_block_reduction + _physic_block_reduction);
        _interAllDmg = _interSlashingDmg + _interPiercingDmg + _interBluntDmg + _interRendingDmg + _interFireDmg + _interFrostDmg + _interShockDmg + _interCausticDmg + _interPoisonDmg + _interUnholyDmg + _interArcaneDmg + _interPsionicDmg + _interSacredDmg;
    }
    
    var _Armor_Piercing = arg7 ? (1 - (Spell_Armor_Piercing / 100)) : (1 - (Armor_Piercing / 100));
    var _kMagic = 1;
    var _slashing = scr_damage_type_calc(arg0, _interSlashingDmg, arg0.tmpSlashing_Resistance, _received, _interAllDmg, _Armor_Piercing, _kMagic);
    var _piercing = scr_damage_type_calc(arg0, _interPiercingDmg, arg0.tmpPiercing_Resistance, _received, _interAllDmg, _Armor_Piercing, _kMagic);
    var _blunt = scr_damage_type_calc(arg0, _interBluntDmg, arg0.tmpBlunt_Resistance, _received, _interAllDmg, _Armor_Piercing, _kMagic);
    var _rending = scr_damage_type_calc(arg0, _interRendingDmg, arg0.tmpRending_Resistance, _received, _interAllDmg, _Armor_Piercing, _kMagic);
    _kMagic = 0.66;
    var _fire = scr_damage_type_calc(arg0, _interFireDmg, arg0.tmpFire_Resistance, _received, _interAllDmg, _Armor_Piercing, _kMagic);
    var _frost = scr_damage_type_calc(arg0, _interFrostDmg, arg0.tmpFrost_Resistance, _received, _interAllDmg, _Armor_Piercing, _kMagic);
    var _shock = scr_damage_type_calc(arg0, _interShockDmg, arg0.tmpShock_Resistance, _received, _interAllDmg, _Armor_Piercing, _kMagic);
    var _caustic = scr_damage_type_calc(arg0, _interCausticDmg, arg0.tmpCaustic_Resistance, _received, _interAllDmg, _Armor_Piercing, _kMagic);
    var _poison = scr_damage_type_calc(arg0, _interPoisonDmg, arg0.tmpPoison_Resistance, _received, _interAllDmg, _Armor_Piercing, _kMagic);
    var _unholy = scr_damage_type_calc(arg0, _interUnholyDmg, arg0.tmpUnholy_Resistance, _received, _interAllDmg, _Armor_Piercing, _kMagic);
    var _arcane = scr_damage_type_calc(arg0, _interArcaneDmg, arg0.tmpArcane_Resistance, _received, _interAllDmg, _Armor_Piercing, _kMagic);
    var _psionic = scr_damage_type_calc(arg0, _interPsionicDmg, arg0.tmpPsionic_Resistance, _received, _interAllDmg, _Armor_Piercing, _kMagic);
    var _sacred = scr_damage_type_calc(arg0, _interSacredDmg, arg0.tmpSacred_Resistance, _received, _interAllDmg, _Armor_Piercing, _kMagic);
    var _magic_damage = math_round(_unholy + _sacred + _psionic + _arcane);
    var _nature_damage = math_round(_fire + _frost + _caustic + _poison + _shock);
    var _damage = math_round(_slashing + _piercing + _blunt + _rending + _magic_damage + _nature_damage);
    is_deal_damage = _damage;
    
    if (_is_unit_target)
    {
        with (arg0)
        {
            if (_unholy > 0)
            {
                if (scr_damage_progress("Unholy_Damage_Progress", Unholy_Damage_Progress, _unholy, 0.7))
                    scr_bodyPartsConditionChange(id, -6);
                
                scr_damage_progress_change(-500 * (_unholy / max_hp), "Caustic_Damage_Progress");
            }
            
            if (_sacred > 0)
            {
                if (scr_damage_progress("Sacred_Damage_Progress", Sacred_Damage_Progress, _sacred, 1.2))
                    scr_pure_damage(-4, id, min(0.1 * max_hp, 20), true, ds_map_find_value_ext(global.actionsLogAOE, "sacred_damage_trigger", "N/A"));
            }
            
            if (_psionic > 0)
            {
                if (scr_damage_progress("Psionic_Damage_Progress", Psionic_Damage_Progress, _psionic, 0.8))
                {
                    if (scr_effect_create(5930, irandom_range(5, 10), arg0, arg0))
                    {
                        with (arg5)
                        {
                            if ((Slashing_Damage + Piercing_Damage + Blunt_Damage + Rending_Damage) > 0)
                                scr_skill_call_passive(6596, id);
                        }
                    }
                }
            }
            
            if (_arcane > 0)
            {
                if (object_index == o_astral_phantasm)
                {
                    with (scr_instance_exists_in_list(5149))
                    {
                        HP_Restoration = _arcane;
                        _damage = max(0, _damage - _arcane);
                        _arcane = 0;
                        event_user(4);
                    }
                }
                else
                {
                    lastDamage = "Arcane";
                    
                    if (scr_damage_progress("Arcane_Damage_Progress", Arcane_Damage_Progress, _arcane, 0.8))
                        scr_restore_mp(id, -min(0.15 * max_mp, 25));
                    
                    scr_skill_call_passive(2082, arg5, -4, false, "arcane_damage");
                }
            }
            
            if (_fire > 0)
            {
                lastDamage = "Fire";
                
                with (scr_instance_exists_in_list(5933))
                    changeDuration(math_round(-_fire * 3));
                
                if (_isPlayer)
                {
                    if (scr_passive_skill_is_open(6559, arg5))
                    {
                        if (_last_skill_is_fire)
                            Fire_Damage_Progress += 5;
                    }
                }
                
                var _damage_n = 100;
                
                if (scr_instance_exists_in_list(5952, arg0.buffs))
                    _damage_n = 500;
                else if (scr_instance_exists_in_list(5953, arg0.buffs))
                    _damage_n = 800;
                
                if (scr_damage_progress("Fire_Damage_Progress", Fire_Damage_Progress, _fire, 0.8, _damage_n))
                {
                    var _duration = irandom_range(2, 5);
                    
                    if (_isPlayer)
                    {
                        if (scr_passive_skill_is_open(6556, arg5))
                        {
                            if (_last_skill_is_fire)
                                _duration += (_duration * 0.33);
                        }
                    }
                    
                    scr_effect_update(5912, id, _duration);
                }
                
                scr_skill_call_passive(6562, arg0, -4, false, "", _fire);
            }
            
            if (_frost > 0)
            {
                if (scr_damage_progress("Frost_Damage_Progress", Frost_Damage_Progress, _frost, 0.8))
                    scr_effect_update(5932, id, irandom_range(4, 8));
            }
            
            if (_caustic > 0)
            {
                if (scr_damage_progress("Caustic_Damage_Progress", Caustic_Damage_Progress, _caustic, 0.8))
                    scr_effect_update(5913, id, irandom_range(4, 8));
            }
            
            if (_poison > 0)
            {
                if (scr_damage_progress("Poison_Damage_Progress", Poison_Damage_Progress, _poison, 0.8))
                    scr_effect_update(5911, id, irandom_range(4, 6));
                
                if (_isPlayerTarget)
                    scr_atr_incr("Intoxication", _poison / 2);
            }
            
            if (_shock > 0)
            {
                arg0.lastDamage = "Shock";
                
                if (scr_damage_progress("Shock_Damage_Progress", Shock_Damage_Progress, _shock, 0.8))
                    scr_effect_create(5920, random_range(4, 5), id, id);
            }
            
            scr_pain_change(arg0, ((25 * ((_slashing * 1) + (_piercing * 0.75) + (_blunt * 1) + (_rending * 1.5) + ((_unholy * 1.5) + (_sacred * 0.75) + (_psionic * 2) + _arcane + ((_fire * 2) + (_frost * 0.5) + (_caustic * 2) + _poison + (_shock * 1))))) / arg0.max_hp) * Pain_K, _damage);
        }
        
        scr_BodyPartHit(arg0, _damage, arg0.Body_Part, _AllDamage, arg6);
    }
    
    is_deal_damage = _damage;
    
    if ((_nature_damage || _magic_damage) && arg4)
    {
        with (arg0)
        {
            with (instance_create_depth(0, 0, 0, o_weaponEffectController))
            {
                target = arg0;
                
                if (_fire)
                    ds_list_add(effectList, 2003);
                
                if (_frost)
                    ds_list_add(effectList, 3159);
                
                if (_caustic)
                    ds_list_add(effectList, 16269);
                
                if (_shock)
                    ds_list_add(effectList, 2004);
                
                if (_arcane)
                    ds_list_add(effectList, 9768);
            }
        }
    }
    
    if (_is_unit_target && instance_exists(o_player) && (arg0.typeID == "beast" || arg0.typeID == "arachnid" || object_is_ancestor(arg0.object_index, c_ghoul)))
    {
        var _flaying_modifier = o_player.Flaying_Modifier;
        
        if (!_isPlayer && _is_unit)
            _flaying_modifier = Flaying_Modifier;
        
        with (arg0)
        {
            var _pd_loss = (((_slashing * 0.75) + (_piercing * 0) + (_blunt * 0.05) + (_rending * 2) + (_fire * 3) + (_poison * 1.5) + (_frost * 0.75) + (_caustic * 3) + (_shock * 1.5) + (_arcane * 1.5) + (_psionic * 0) + (_unholy * 3) + (_sacred * 0)) / max_hp) * 100 * _flaying_modifier;
            Pelt_Durability = max(0, Pelt_Durability - _pd_loss);
            Fried_Meat_Scale = max(0, Fried_Meat_Scale - _fire);
            Rotten_Meat_Scale = max(0, Rotten_Meat_Scale - (10 * _poison) - (5 * _caustic) - (15 * _unholy) - (0.5 * _arcane));
        }
    }
    
    if (_isPlayer)
    {
        scr_hunger_change(0.02);
        scr_thirsty_change(0.025);
    }
    else if (_isPlayerTarget)
    {
        if (_unholy)
            scr_psy_change("SanitySituational", -0.01 * _unholy, "unholy_damage");
    }
    
    if (arg8 && scr_actionsLogVisible(arg0))
        scr_actionsLogGetAttributesDamages(_damage, [_slashing, "Slashing", _piercing, "Piercing", _blunt, "Blunt", _rending, "Rending", _unholy, "Unholy", _sacred, "Sacred", _psionic, "Psionic", _arcane, "Arcane", _fire, "Fire", _frost, "Frost", _caustic, "Caustic", _poison, "Poison", _shock, "Shock"]);
    
    if (!_isPlayer && _is_unit)
    {
        global.RecivedDamage += _damage;
        
        if (_dmg_type != "Blunt_Damage")
            DamageType = _dmg_type;
        
        scr_enemy_damage_load();
    }
    
    if (arg2 > 0)
    {
        var _block_reduction = math_round(_physic_block_reduction + (_magic_block_reduction * 2));
        
        with (arg0)
        {
            Block_RecoveryStatus = clamp(Block_RecoveryStatus - (_block_reduction / Block_PowerMax), 0, 1);
            Block_Power = math_round(Block_PowerMax * Block_RecoveryStatus);
        }
    }
    
    with (o_pass_skill_dispersion)
    {
        if (owner == arg0)
        {
            damage = _magic_damage + _nature_damage;
            magic_damage = _magic_damage;
            nature_damage = _nature_damage;
            
            if (damage > 0)
                event_user(3);
        }
    }
    
    return _damage;
}

function scr_get_body_part_data(arg0, arg1, arg2, arg3)
{
    with (arg0)
    {
        tmpDEF = DEF;
        
        if (arg3 && arg1 == "NA")
        {
            if (Body_Part_target == "")
            {
                arg1 = scr_choose_body_part();
            }
            else
            {
                arg1 = Body_Part_target;
                Body_Part_target = "";
            }
        }
        
        Body_Part = arg1;
        var _bodypart_data;
        
        if (arg3)
        {
            _bodypart_data = variable_struct_get(global.body_parts, arg1);
            
            if (__is_undefined(_bodypart_data))
            {
                show_message_async("Unknown body part in struct: " + string(arg1));
                arg1 = "tors";
                Body_Part = arg1;
                _bodypart_data = variable_struct_get(global.body_parts, arg1);
            }
            
            Body_Part_DEF = _bodypart_data.def;
            tmpDEF = variable_instance_get(id, Body_Part_DEF);
            
            if (arg2)
                noise_body_part = _bodypart_data.item;
        }
        else
        {
            tmpDEF = DEF;
        }
        
        var _resist_types = ["Slashing", "Piercing", "Blunt", "Rending", "Bleeding", "Fire", "Frost", "Caustic", "Poison", "Shock", "Arcane", "Unholy", "Sacred", "Psionic"];
        var _length = array_length(_resist_types);
        
        for (var i = 0; i < _length; i++)
        {
            var _type = _resist_types[i];
            var _default_resist = variable_instance_get_ext(id, _type + "_Resistance", 0);
            var _bodypart_resist = _default_resist;
            
            if (arg3)
                _bodypart_resist = _type + "_Resistance_" + _bodypart_data.resist;
            
            var _final_resist = variable_instance_get_ext(id, _bodypart_resist, _default_resist);
            variable_instance_set(id, "tmp" + _type + "_Resistance", _final_resist);
        }
    }
}

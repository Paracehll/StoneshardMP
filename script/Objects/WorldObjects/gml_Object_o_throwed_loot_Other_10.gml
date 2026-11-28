event_inherited();

if (!instance_exists(owner))
{
    instance_destroy();
    exit;
}

var _target = target;
var _is_player = is_player(owner);
var _is_player_target = is_player(_target);
var _is_unit_target = instance_is(_target, 3804);
var _arrow = id;
var _k = 1;
var _damage = 0;
var _weapon_type = type;

if (_is_player)
{
    if (is_weapon)
    {
        _k = scr_weapon_balance(id, "DMG");
        _damage = damage;
        damage = _damage * _k * (0.8 + (owner.STR * 0.01) + (owner.AGL * 0.01));
    }
    else if (Weight == "Medium")
    {
        _damage = 6;
    }
    else if (Weight == "Heavy")
    {
        _damage = 10;
    }
    else if (Weight == "Light")
    {
        _damage = 3;
    }
    else if (Weight == "Very Light")
    {
        _damage = 1;
    }
    else if (Weight == "Net")
    {
        _damage = 0;
    }
    
    if (Material == "glass")
        _k = 1.4;
    else if (Material == "metal" || Material == "stone")
        _k = 1.6;
    
    var _weaponDamage = 0;
    
    with (o_player)
        _weaponDamage = scr_buff_param("Weapon_Damage");
    
    if (isSlingThrow)
    {
        _k = scr_weapon_balance(id, "DMG");
        damage = ((slingDamage + (_damage * _k * (0.8 + (owner.STR * 0.01) + (owner.AGL * 0.01)))) * (100 + _weaponDamage + (1.5 * owner.STR))) / 100;
    }
    else
    {
        _k = scr_weapon_balance(id, "DMG");
        damage = _damage * _k * (0.8 + (owner.STR * 0.01) + (owner.AGL * 0.01));
    }
}

var _all_damage = damage;
var _loot_object = loot_object;

if (instance_exists(target))
{
    if (is_shield_block)
        scr_skill_call_buff(259, target, "absorb");
    
    if (scr_can_be_broken(target) && !is_shield_block)
    {
        if (Body_Part == "")
        {
            if (object_is_ancestor(target.object_index, o_unit))
            {
                with (target)
                    other.Body_Part = scr_choose_body_part();
            }
        }
        
        with (owner)
        {
            var _damage_type_original = DamageType;
            scr_damage_init();
            CRTD = 125;
            Armor_Piercing = other.Armor_Piercing;
            var _damage_type = "Blunt_Damage";
            shoot_attack = true;
            
            if (!other.is_weapon)
            {
                Blunt_Damage = _all_damage;
                
                if (_loot_object.object_index == o_loot_bomb_acid)
                {
                    Poison_Damage = 10;
                    Caustic_Damage = 15;
                }
                else if (_loot_object.object_index == o_loot_torch)
                {
                    with (_loot_object)
                    {
                        if (ds_map_find_value(data, "is_fire") == true)
                            other.Fire_Damage = 6;
                    }
                }
                else if (_loot_object.object_index == o_loot_caltrop)
                {
                    Piercing_Damage = 4;
                    Blunt_Damage = 0;
                }
                else if (_loot_object.object_index == o_loot_bomb_fire)
                {
                    Fire_Damage = 20;
                    Caustic_Damage = 5;
                }
                else if (other.Material == "glass")
                {
                    Piercing_Damage = _all_damage * 0.5;
                    Blunt_Damage *= 0.5;
                }
                
                if (_loot_object.object_index == o_loot_oil)
                {
                    with (other.target)
                    {
                        if (object_is(object_index, 677) && is_execute == 0)
                        {
                            Fire_Resistance = 0;
                            is_execute = 1;
                            diss = 400;
                        }
                    }
                }
            }
            else
            {
                if (_weapon_type == "sword" || _weapon_type == "dagger" || _weapon_type == "2hsword")
                {
                    Piercing_Damage = _all_damage;
                    _damage_type = "Piercing_Damage";
                }
                else if (_weapon_type == "axe" || _weapon_type == "2haxe")
                {
                    Slashing_Damage = _all_damage;
                    _damage_type = "Slashing_Damage";
                }
                else
                {
                    Blunt_Damage = _all_damage;
                }
                
                if (scr_passive_skill_is_open(6472, id))
                {
                    if (_weapon_type == "dagger")
                        Piercing_Damage *= 1.5;
                }
            }
            
            var _isCrit = scr_chance_value(other.isSlingThrow ? CRT : ((-19 + PRC + STR) - (_target.Crit_Avoid / 100)));
            var _isFumble = scr_chance_value((FMB + 15) - (1.5 * AGL));
            var _isBlock = scr_attack_shot_block_chance(_target);
            
            with (_target)
                last_attacker = other.id;
            
            DamageType = _damage_type;
            var _bodypart = other.Body_Part;
            _damage = 0;
            
            if (_all_damage)
            {
                if (_isBlock)
                    _damage = scr_attack_result_block(_target, false, false, _is_unit_target, _is_player_target, _is_player, _isFumble, false, _isCrit, _bodypart, _loot_object);
                else if (_isFumble)
                    _damage = scr_attack_result_fumble(_target, false, false, _is_unit_target, _is_player_target, _is_player, false, _bodypart, _loot_object);
                else
                    _damage = scr_attack_result_hit(_target, false, false, _is_unit_target, _is_player_target, _is_player, _isCrit, _bodypart, _loot_object);
            }
            
            if (_damage)
            {
                if (_is_unit_target)
                {
                    scr_random_speech("throwDamage", -4, id, true);
                    
                    with (_target)
                        alarmPercent = 100;
                }
                
                scr_audio_play_at(scr_audio_weapon_impact(_damage_type));
            }
            else
            {
                with (_target)
                {
                    diss -= 200;
                    
                    if (object_is_ancestor(object_index, o_NPC))
                        scr_npc_attack_crime();
                }
            }
            
            shoot_attack = false;
            DamageType = _damage_type_original;
        }
        
        with (_target)
        {
            if (_damage > 3)
            {
                last_range_damage = 0;
                scr_FSM_damage_trigger();
            }
            
            last_skill_damage = _damage;
        }
    }
    
    if (loot_object.object_index == o_loot_bone)
    {
        with (_target)
        {
            if (object_is_ancestor(object_index, c_ghoul) && HP <= 0)
                scr_steam_achivment("Right_Back_at_You");
        }
    }
}

event_user(1);

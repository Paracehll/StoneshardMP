function scr_enemy_cast_spell()
{
    var _CRIT = false;
    var _target = target;
    var _branch = "";
    
    if (skill_target != -4)
        _target = skill_target;
    
    if (_target.object_index == o_path_target)
        return -4;
    
    var _spell = __asset_get_index(scr_get_value_Dmap(skill, "idName"));
    var _type = scr_get_value_Dmap(skill, "Target");
    var _class = scr_get_value_Dmap(skill, "Class");
    var _kd = max(0, round((scr_get_value_Dmap(skill, "max_KD") * Cooldown_Reduction) / 100));
    var _mp_cost = 0;
    var _kd_increase = 1;
    var _category = scr_get_value_Dmap(skill, "Category");
    var _is_maneuver = false;
    var _is_stance = false;
    var _is_charge = false;
    var _is_attack = false;
    var _is_spell = false;
    var _buff = -4;
    
    if (_category != 0)
    {
        _is_maneuver = ds_list_find_index(_category, "Maneuver") >= 0;
        _is_stance = ds_list_find_index(_category, "Stance") >= 0;
        _is_charge = ds_list_find_index(_category, "Charge") >= 0;
        _is_attack = ds_list_find_index(_category, "Attack") >= 0;
        _is_spell = ds_list_find_index(_category, "Spell") >= 0;
        scr_skill_call_buff(3022, id, ds_list_find_value(_category, 0));
    }
    
    if (_class == "spell")
        _mp_cost = math_round(scr_get_value_Dmap(skill, "MP") * ((Spells_Energy_Cost / 100) + (Abilities_Energy_Cost / 100)));
    else
        _mp_cost = math_round(scr_get_value_Dmap(skill, "MP") * ((Skills_Energy_Cost / 100) + (Abilities_Energy_Cost / 100)));
    
    switch (skill)
    {
        case "Brace_For_Impact":
            if (Armor_Type == "Heavy")
                _kd_increase = 0.75;
            
            break;
        
        case "Battering_Ram":
            if (Armor_Type == "Light")
                _kd_increase = 0.5;
            
            break;
    }
    
    if (_is_attack || _is_spell)
    {
        with (scr_instance_exists_in_list(5405))
        {
            _kd_increase += 0.5;
            
            with (target)
            {
                scr_temp_incr_atr("FMB", 50, 1, id, id, true);
                Miscast_Chance += 50;
            }
        }
        
        scr_skill_call_buff(5405);
        scr_skill_call_passive(6485, id);
    }
    
    if (scr_stance_training(id))
    {
        if (_is_maneuver || _is_stance)
        {
            _mp_cost = math_round(_mp_cost * 0.8);
            _kd = math_round(_kd * 0.8);
        }
    }
    
    if (scr_passive_skill_is_open(6587, id))
    {
        if (_is_charge)
            _mp_cost = math_round(_mp_cost * 0.5);
    }
    
    if (scr_passive_skill_is_open(6595, id))
    {
        if (skill == "Sudden_Strike")
        {
            with (_target)
            {
                if (scr_instance_exists_in_list(5920) || scr_instance_exists_in_list(5918) || scr_instance_exists_in_list(5930) || scr_instance_exists_in_list(6043) || scr_instance_exists_in_list(5922) || scr_instance_exists_in_list(5917))
                {
                    _mp_cost = math_round(_mp_cost * 0.5);
                    _kd = math_round(_kd * 0.5);
                }
            }
        }
    }
    
    if (scr_instance_exists_in_list(3479))
        _mp_cost = math_round(0.8 * _mp_cost);
    
    var _fumble = false;
    var _name = ds_map_find_value_ext(global.skill_name_text, skill, skill);
    var _armor_piercing = string_to_real(scr_get_value_Dmap(skill, "AP")) + -15 + (1.5 * PRC);
    scr_setside(_target);
    scr_skill_mute_damage(_mp_cost);
    
    if (_class == "spell")
    {
        with (scr_instance_exists_in_list(8820))
        {
            MPcost = _mp_cost;
            event_user(4);
        }
        
        var _wet_fmb = 0;
        _branch = scr_get_value_Dmap(skill, "Branch");
        
        if (_branch == "electromancy")
        {
            var _wet = scr_instance_exists_in_list(5933);
            
            with (_wet)
            {
                if (stage > 1)
                    _wet_fmb = 10 * stage;
            }
            
            scr_skill_call_passive(9196, id);
        }
        else if (_branch == "pyromancy")
        {
            scr_skill_call_passive(6560, id);
        }
        
        var _is_open = scr_passive_skill_is_open(1024, id);
        var _count = 0;
        
        if (_is_open)
        {
            var _size = array_length(skill_id_name);
            
            for (var i = 0; i < _size; i++)
            {
                if (scr_get_value_Dmap(skill_id_name[i], "Branch") == _branch)
                    _count++;
            }
            
            _size = ds_list_size(pass_skill);
            
            for (var i = 0; i < _size; i++)
            {
                with (ds_list_find_value(pass_skill, i))
                {
                    if (branch == _branch)
                        _count++;
                }
            }
        }
        
        _fumble = scr_chance_value((Miscast_Chance + scr_get_value_Dmap(skill, "FMB") + _wet_fmb) - (1.5 * _is_open * _count));
        
        if (_fumble)
        {
            scr_magic_fumble(_mp_cost, _branch, _type, _name, id, _target);
        }
        else
        {
            if (_type != "No Target")
                _CRIT = scr_chance_value(Miracle_Chance);
            
            if (scr_actionsLogVisible())
            {
                var _caster_name = scr_actionsLogGetName(id);
                var _target_name = scr_actionsLogGetName(_target);
                var _spell_name = scr_actionsLogGetNameSkill(-4, _name);
                
                if (_type == "Target Object" || _type == "Target Ally")
                {
                    if (scr_actionsLogVisible(_target))
                    {
                        if (_CRIT)
                            scr_actionsLog("castSpellTargetMiracle", [_caster_name, _spell_name, _target_name]);
                        else
                            scr_actionsLog("castSpellTarget", [_caster_name, _spell_name, _target_name]);
                    }
                }
                else if (_CRIT)
                {
                    scr_actionsLog("castSpellMiracle", [_caster_name, _spell_name]);
                }
                else
                {
                    scr_actionsLog("castSpell", [_caster_name, _spell_name]);
                }
            }
        }
        
        scr_noise_produce(scr_noise_enemy_cast(), grid_x, grid_y);
    }
    else if (scr_actionsLogVisible())
    {
        var _spell_name = scr_actionsLogGetNameSkill(-4, _name);
        
        if (scr_actionsLogVisible(_target) && (_type == "Target Object" || _type == "Target Ally"))
            scr_actionsLog("useSkillTarget", [scr_actionsLogGetName(id), _spell_name, scr_actionsLogGetName(_target)]);
        else
            scr_actionsLog("useSkill", [scr_actionsLogGetName(id), _spell_name]);
    }
    
    if (_kd > 0)
        _kd++;
    
    scr_set_kd(skill, "KD", _kd * _kd_increase);
    MP = max(0, MP - _mp_cost);
    var _seal_exist = -4;
    
    if (_class == "spell")
    {
        _seal_exist = scr_instance_exists_in_list(7518, buffs);
        
        with (_seal_exist)
        {
            if (magic_school != _branch)
                is_new_school = true;
            else
                is_new_school = false;
            
            magic_school = _branch;
            magic_type = _type;
            
            if (!_seal_exist)
                can_change = false;
            
            event_user(4);
        }
        
        scr_skill_call_passive(6483, id);
        
        if (_CRIT)
        {
            if (scr_passive_skill_is_open(9234, id))
                scr_effect_update(4052, id, 5, 2);
        }
    }
    
    if ((_type == "No Target" || _type == "Target Ally" || _type == "Target Object") && scr_get_value_Dmap(skill, "duration") != 0)
    {
        var _dur = scr_get_value_Dmap(skill, "duration");
        
        if (!(_seal_exist && _spell == 6693))
        {
            var _buff_target = (_type == "No Target") ? id : _target;
            
            if (_type == "Target Object")
                _buff_target = scr_skill_reflection(_buff_target);
            
            _buff = scr_effect_create(_spell, _dur, _buff_target, id);
        }
    }
    else if (_type == "Target Area")
    {
        scr_cast_aoe_spell(_spell, _target, id, _armor_piercing, x, y, __asset_get_index(scr_get_value_Dmap(skill, "main_spell")), _name, _CRIT, scr_get_value_Dmap(skill, "is_moving_zone"));
    }
    else
    {
        if (scr_get_value_Dmap(skill, "is_missile"))
            _target = scr_shoot_target_miss(_target, id, Hit_Chance, false);
        
        scr_cast_spell(_spell, _target, id, _armor_piercing, x, y, _CRIT, _name);
    }
    
    if (scr_get_value_Dmap(skill, "Metacategory") == "weapon")
    {
        with (o_Bandit)
        {
            if (id != other.id && !object_is_ancestor(object_index, o_bandit_dog_parent))
            {
                if (state == "attack" && scr_tile_distance(id, other.id) <= other.VSN)
                {
                    scr_random_speech("attackskillAlliesBandit", -4, id);
                    break;
                }
            }
        }
        
        if (_is_attack)
        {
            with (o_b_honed_moves)
            {
                if (target == other.id)
                {
                    stage++;
                    event_user(5);
                }
            }
            
            scr_skill_call_buff(539);
        }
    }
    
    scr_skill_call_buff(5929, id);
    
    if (_is_spell)
    {
        scr_skill_call_passive(1037, id);
        scr_skill_call_buff(539);
        var _id = id;
        
        with (o_enemy_pass_twisted_words)
        {
            with (owner)
            {
                if (id != _id && faction_key == _id.faction_key)
                {
                    if (scr_enemy_vision_check(id, _id))
                    {
                        with (other.id)
                            event_user(3);
                    }
                }
            }
        }
        
        with (_target)
        {
            if (object_is_ancestor(object_index, o_unit) && scr_instance_exists_in_list(5942) && (_type == "Target Object" || _type == "Target Ally"))
            {
                scr_temp_effect_update(5942, other.id, "Magic_Power", 6, 6, 6);
                scr_temp_effect_update(5942, other.id, "Healing_Received", 6, 6, 6);
                scr_restore_mp(other.id, 0.06 * other.max_mp, scr_actionsLogGetName(5942));
                scr_skill_category_change_KD_enemy(other.id, -1);
            }
        }
    }
    
    if (_is_attack)
    {
        with (o_pass_skill_spirit_and_body)
        {
            if (owner == other.id)
                event_user(5);
        }
    }
    
    if (_is_maneuver)
    {
        with (o_pass_skill_no_retreat)
        {
            if (owner == other.id)
                update_coordinate = true;
        }
        
        scr_skill_call_buff(8800);
    }
    
    if (_is_maneuver || _is_stance)
    {
        scr_skill_call_passive(595, id);
        scr_skill_call_passive(6573, id);
    }
    
    with (scr_instance_exists_in_list(3479))
        instance_destroy();
    
    scr_backfire_damage_change(id, 30);
    
    with (o_db_sin)
    {
        if (_buff != id && owner == other.id)
            event_user(4);
    }
}

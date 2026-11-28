function scr_skill_damage(arg0 = target, arg1 = true, arg2 = true, arg3 = "NA", arg4 = false)
{
    if (!instance_exists(owner))
        return 0;
    
    if (!instance_exists(arg0))
        return 0;
    
    if (!scr_can_be_broken(arg0))
        return 0;
    
    if (arg0.object_index == o_skill_aoe_zone)
        return 0;
    
    if (!variable_instance_exists(owner, "Magic_Power"))
        return 0;
    
    Magic_Power = owner.Magic_Power;
    Bodypart_Damage = owner.Bodypart_Damage;
    Pain_K = owner.Pain_K;
    
    if (variable_instance_exists(id, "damage"))
    {
        Armor_Piercing += damage;
        Spell_Armor_Piercing += damage;
    }
    
    if (is_player(owner))
    {
        with (arg0)
            scr_agred(100);
    }
    
    var _isUnitTarget = false;
    var dmg = 0;
    var _dmg_k = is_crit ? max(1, owner.Miracle_Power / 100) : 1;
    
    with (arg0)
    {
        last_attacker = other.owner;
        _isUnitTarget = object_is(object_index, 3804);
        
        if (arg3 != "NA")
            arg3 = scr_choose_body_part(arg3);
        
        if (arg4 && _isUnitTarget)
        {
            var _dir = -45;
            var _offset = 12;
            var _image_xscale = image_xscale;
            
            with (scr_block_effect_create(id, _dir, _offset))
                image_xscale = _image_xscale;
        }
    }
    
    var _blockPower = (arg4 && _isUnitTarget) ? arg0.Block_Power : 0;
    dmg = scr_damage_calculation(arg0, _dmg_k, _blockPower, arg3, false, owner, true, true);
    
    if (dmg > 0)
    {
        if (object_is(object_index, 5296))
            scr_skill_call_passive(1289, owner);
    }
    
    if (arg2)
    {
        if (scr_actionsLogVisible(arg0))
        {
            if (object_is(object_index, 5291) && is_missile)
            {
                var _skillName = scr_actionsLogGetName(id, name);
                var _targetName = scr_actionsLogGetName(arg0);
                
                if (dmg > 0)
                {
                    var _target_bodypart = scr_actionsLogGetTargetBodypart(arg0);
                    
                    if (arg4)
                    {
                        if (_target_bodypart != "N/A")
                            scr_actionsLog("missileBlockPart", [_skillName, _targetName, scr_colorTextStringColorTagApply(_tmpBlockReduction, "~w~"), scr_colorTextStringColorTagApply(dmg, "~w~"), _target_bodypart]);
                        else
                            scr_actionsLog("missileBlockPartObject", [_skillName, _targetName, scr_colorTextStringColorTagApply(_tmpBlockReduction, "~w~"), scr_colorTextStringColorTagApply(dmg, "~w~")]);
                    }
                    else if (_target_bodypart != "N/A")
                    {
                        scr_actionsLog("missileHit", [_skillName, _targetName, scr_colorTextStringColorTagApply(dmg, "~w~"), _target_bodypart]);
                    }
                    else
                    {
                        scr_actionsLog("missileHitObject", [_skillName, _targetName, scr_colorTextStringColorTagApply(dmg, "~w~")]);
                    }
                }
                else if (arg4)
                {
                    scr_actionsLog("missileBlockFull", [_skillName, _targetName, scr_colorTextStringColorTagApply(_tmpBlockReduction, "~w~")]);
                }
                else
                {
                    scr_actionsLog("missileNoDamage", [_skillName, _targetName]);
                }
            }
            else
            {
                scr_actionsLogHealthLoss(id, arg0, dmg, false, scr_actionsLogGetNameSkill(id, name), "N/A");
            }
        }
    }
    
    var dir = point_direction(x, y, arg0.x, arg0.y);
    arg0.diss = 200;
    arg0.drawdir = dir;
    
    if (dmg > 0)
    {
        with (owner)
        {
            if (object_is(object_index, 3804))
            {
                if (on_damage_method != -4)
                    on_damage_method(arg0);
            }
        }
        
        scr_simple_damage(arg0, dmg);
        scr_damage_info(arg0, dmg, is_crit);
        
        if (is_player(owner))
        {
            scr_skill_call_buff(6164, 5376, scr_tile_distance_min(owner, arg0));
            
            with (o_state_deathwish)
                damage = dmg;
        }
        
        with (arg0)
        {
            if (object_is_ancestor(other.owner.object_index, o_unit))
            {
                scr_save_damage_received(other.owner, dmg);
                last_skill_damage = dmg;
                
                if (other.is_crit)
                    scr_crit_death(other.owner, true);
            }
        }
        
        if (arg1)
        {
            with (arg0)
                scr_blood_emit(8, 8, dir, 0);
        }
        
        if (scr_chance_value(66, 1))
        {
            var emo_snd = scr_audio_hit_find(arg0.emo_sound);
            
            if (emo_snd > 0)
                scr_audio_play_at(emo_snd);
        }
    }
    
    with (arg0)
        scr_skill_call_buff(1568);
    
    return dmg;
}

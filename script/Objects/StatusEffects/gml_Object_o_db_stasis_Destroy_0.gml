event_inherited();
effect_id = scr_onUnitEffectDestroy(effect_id);
effect_id2 = scr_onUnitEffectDestroy(effect_id2);

with (target)
{
    ds_list_delete(lock_turn, 0);
    ds_list_delete(lock_attack, 0);
    ds_list_delete(lock_skills, 0);
    ds_list_delete(lock_items, 0);
    ds_list_delete(lock_spells, 0);
    Knockback_Immunity = Move_Immunity;
    can_speak = other.target_can_speak;
    
    if (is_player())
    {
        with (o_skill_ico)
            event_user(15);
    }
    
    is_life = !isIdleAnimation;
}

if (passive_skill_is_open)
{
    with (owner)
    {
        buffs_is_change = true;
        scr_effect_create(5233, 1, id, id);
        buffs_is_change = false;
    }
}

if (instance_exists(owner))
{
    Arcane_Damage = (100 * ((owner.Magic_Power + owner.Arcanistic_Power) / 100) * save_counter) / 100;
    
    if (Arcane_Damage > 0)
    {
        var _length = 0;
        var _target_array = [];
        
        with (owner)
        {
            scr_audio_play_at(2581);
            _target_array = scr_get_target_array();
        }
        
        if (!passive_skill_is_open)
            array_push(_target_array, owner);
        
        _length = array_length(_target_array);
        
        for (var i = 0; i < _length; i++)
        {
            target = _target_array[i];
            scr_damage_with_calc(target, true, 0, id, true);
            
            if (object_is_ancestor(target.object_index, o_unit))
            {
                var _chance = 80 * ((owner.Magic_Power + owner.Arcanistic_Power) / 100) * (1 - (target.Stun_Resistance / 100));
                
                if (is_teleport)
                    _chance *= 2;
                
                if (scr_chance_value(_chance))
                    scr_effect_create(5920, 3, target, target);
            }
        }
    }
}

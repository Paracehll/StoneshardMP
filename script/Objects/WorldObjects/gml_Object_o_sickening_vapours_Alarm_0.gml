if (is_player(target))
{
    if (instance_exists(owner))
    {
        Unholy_Damage = 3;
        Poison_Damage = 9;
    }
    
    scr_skill_damage();
    
    with (target)
    {
        scr_guiAnimation_ext(x, y, 3108);
        scr_audio_play_at(416);
        var _size = ds_list_size(buffs);
        var i = _size - 1;
        
        while (i >= 0)
        {
            with (ds_list_find_value(buffs, i))
            {
                if (have_duration)
                {
                    if (instance_is(id, 6050))
                    {
                        duration -= 1;
                        
                        if (duration <= 0)
                            instance_destroy();
                    }
                    else if (instance_is(id, 5902))
                    {
                        duration = min(max_duration, duration + 3);
                    }
                }
            }
            
            i--;
        }
    }
}
else
{
    with (target)
    {
        scr_restore_hp(id, 0.06 * max_hp, scr_actionsLogGetNameSkill(other.id));
        var _buff_array = scr_instance_in_list(6050, buffs, 1);
        var _length = array_length(_buff_array);
        
        for (var i = 0; i < _length; i++)
        {
            with (_buff_array[i])
                duration = min(max_duration, duration + 3);
        }
        
        var _debuff_array = scr_instance_in_list(5902, buffs, 1);
        _length = array_length(_debuff_array);
        
        if (_length)
        {
            with (_debuff_array[irandom(_length - 1)])
                instance_destroy();
        }
    }
}

event_inherited();

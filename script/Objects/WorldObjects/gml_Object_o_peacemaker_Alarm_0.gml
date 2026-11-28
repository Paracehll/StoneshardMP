var count = 0;

if (instance_exists(owner) && instance_exists(target))
{
    if (is_player(owner))
    {
        xx = o_floor_target.x;
        yy = o_floor_target.y;
    }
    else
    {
        var _array = owner.skill_peacemaker_coords;
        xx = _array[0];
        yy = _array[1];
    }
    
    scr_skill_call_buff(6070, owner);
    var _wd = -10;
    var _daze = 50 + owner.STR + owner.PRC;
    var _stagger = 40 + owner.STR + owner.AGL;
    
    with (owner)
    {
        Weapon_Damage += _wd;
        Daze_Chance += _daze;
        Stagger_Chance += _stagger;
        scr_audio_play_at(choose(1208, 1208));
        var _target_array = scr_get_target_array();
        var _length = array_length(_target_array);
        
        for (var i = 0; i < _length; i++)
        {
            other.target = _target_array[i];
            scr_skill_hit(choose(960, 961));
            var hit = scr_skill_attack("2hStaff");
            
            if (attack_result != "miss")
                count++;
        }
    }
}

if (count > 0)
{
    repeat (count)
    {
        scr_temp_effect_update(object_index, owner, "Abilities_Energy_Cost", -10, 5, 3);
        scr_temp_effect_update(object_index, owner, "Miscast_Chance", -10, 5, 3);
        scr_temp_effect_update(object_index, owner, "FMB", -10, 5, 3);
    }
}

if (count == 0)
    alarm[1] = 5;
else
    alarm[1] = 10;

if (!is_execute && instance_exists(o_player) && instance_exists(point))
{
    is_execute = true;
    var i_id = -4;
    var count = 0;
    var _list = scr_bresenhams_line_get_list(owner.x, owner.y, target.x, target.y);
    var _size = ds_list_size(_list);
    
    var _create_spell = function(arg0, arg1)
    {
        if (scr_pat_prototype(arg0, arg1) && !scr_tile_get_instance(arg0, arg1))
            return -4;
        
        with (instance_create_depth(arg0, arg1, 0, spell))
        {
            damage = other.damage;
            direction = point_direction(x, y, other.point.x, other.point.y);
            name = other.name;
            owner = other.owner;
            target = other.point;
            is_crit = other.is_crit;
            return id;
        }
    };
    
    for (var i = 0; i < _size; i += 2)
    {
        var _x = ds_list_find_value(_list, i) * 26;
        var _y = ds_list_find_value(_list, i + 1) * 26;
        
        if (__is_undefined(_x) || __is_undefined(_y))
            continue;
        
        _x = scr_round_cell(_x) + 13;
        _y = scr_round_cell(_y) + 13;
        i_id = _create_spell(_x, _y);
        count++;
    }
    
    _list = __dsDebuggerListDestroy(_list);
    
    if (i_id)
    {
        repeat (7 - count)
        {
            var side = scr_side_point_target(owner.x, owner.y, i_id.x, i_id.y);
            var _x = i_id.x - side[0];
            var _y = i_id.y - side[1];
            i_id = _create_spell(_x, _y);
            
            if (!i_id)
                break;
        }
    }
    
    with (owner)
    {
        scr_audio_play_at(291);
        is_cast_spell = 1;
        scr_skill_set_animation(15102, "aether_start", true, true, true);
        scr_temp_incr_atr("Knockback_Resistance", 200, 1, id, id);
    }
}

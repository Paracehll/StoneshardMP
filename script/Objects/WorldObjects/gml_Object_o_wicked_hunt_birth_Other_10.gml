if (!is_execute && instance_exists(o_player) && instance_exists(point))
{
    var _id = id;
    var _line_array = scr_unit_skill_bestial_charge_line_get(owner, target, 6);
    var _count = array_length(_line_array);
    
    for (var i = 0; i < _count; i += 2)
    {
        var _x = _line_array[i];
        var _y = _line_array[i + 1];
        is_execute = true;
        
        with (instance_create_depth(_x, _y, 0, spell))
        {
            damage = _id.damage;
            direction = point_direction(x, y, _id.point.x, _id.point.y);
            name = _id.name;
            owner = _id.owner;
            target = _id.point;
            is_crit = _id.is_crit;
        }
    }
    
    with (owner)
    {
        scr_audio_play_at(1934);
        scr_skill_set_animation(14268, "dash_charge");
        scr_temp_incr_atr("Knockback_Resistance", 200, 1, id, id);
        scr_temp_incr_atr("EVS", 33, 2, id, id);
        is_cast_spell = 1;
    }
}

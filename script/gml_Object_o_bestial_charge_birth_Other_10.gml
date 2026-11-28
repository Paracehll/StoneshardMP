if (!is_execute)
{
    if (instance_exists(o_player))
    {
        if (instance_exists(point))
        {
            var _id = id;
            var _line_array = scr_unit_skill_bestial_charge_line_get(owner, target, 5);
            var _count = array_length(_line_array);
            
            for (var i = 0; i < _count; i += 2)
            {
                var _x = _line_array[i];
                var _y = _line_array[i + 1];
                is_execute = true;
                
                with (instance_create_depth(_x, _y, 0, spell))
                {
                    damage = other.damage;
                    direction = point_direction(x, y, other.point.x, other.point.y);
                    name = other.name;
                    owner = other.owner;
                    target = other.point;
                    is_crit = other.is_crit;
                }
            }
            
            with (owner)
            {
                scr_audio_play_at(1934);
                scr_skill_set_animation(7715, "dash_charge");
                scr_temp_incr_atr("Knockback_Resistance", 200, 1, id, id);
                is_cast_spell = 1;
            }
        }
    }
}

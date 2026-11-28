var _can_interract = scr_skill_can_interact();

if (_can_interract)
{
    var _cast_x = scr_round_cell(mouse_x) + 13;
    var _cast_y = scr_round_cell(mouse_y) + 13;
    
    if (pointed == "Target Point")
    {
        if (is_missile)
        {
            with (o_player)
                size = "tiny";
            
            target = scr_attack_tile(missile_target);
            
            with (o_player)
                size = "medium";
        }
        else if (is_movement)
        {
            target = scr_attack_tile_get_back_target(_cast_x, _cast_y, 7021);
        }
        else
        {
            var _x = _cast_x;
            var _y = _cast_y;
            
            if (instance_exists(o_state_irrationality) && scr_chance_value(5 + (5 - (scr_atr("Morale") / 10)) + (5 - (scr_atr("Sanity") / 10))))
            {
                var _range = max(1, range - 1);
                _x = clamp(_x + choose(26, -26), _x - (_range * 26), _y + (_range * 26));
                _y = clamp(_y + choose(26, -26), _x - (_range * 26), _y + (_range * 26));
                
                if (check_collision && scr_pat_prototype(_x, _y))
                {
                    _x = _cast_x;
                    _y = _cast_y;
                }
            }
            
            target = scr_attack_tile_get_back_target(_x, _y);
        }
    }
    
    if (target)
    {
        if (object_is_ancestor(target.object_index, o_unit))
        {
            if (target.Unbreakable)
            {
                _can_interract = false;
            }
            else if ((ignore_giant && (target.is_poly_cell || target.size == "giant")) || (ignore_stationary && target.no_tp))
            {
                _can_interract = false;
                
                if (giant_skill_denied != -4)
                    giant_skill_denied();
            }
            else if (target.has_the_high_ground)
            {
                if (branch != "ranged" && class == "skill")
                    _can_interract = false;
            }
        }
        else if (object_is_ancestor(target.object_index, o_abstract_stuff))
        {
            if (!is_movement)
            {
                if (!target.can_broke)
                    target = instance_create_depth(_cast_x, _cast_y, 0, o_attacked_target);
            }
        }
    }
}

scr_skill_prepare_to_use(_can_interract);

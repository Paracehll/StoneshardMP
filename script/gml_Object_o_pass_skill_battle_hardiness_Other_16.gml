event_inherited();

if (instance_exists(owner))
{
    if (is_open && !first_move)
    {
        with (owner)
        {
            var _body;
            
            if (!other.is_enemy_skill)
                _body = scr_body_get_weight();
            else
                _body = Armor_Type;
            
            if (x == other.target_x && y == other.target_y)
            {
                if (_body == "Heavy")
                {
                    scr_temp_effect_update(other.object_index, id, "Abilities_Energy_Cost", -3, 6, 5);
                    scr_temp_effect_update(other.object_index, id, "Crit_Avoid", 3, 6, 5);
                }
            }
            else if (_body == "Light")
            {
                var _distance = scr_tile_distance_xy(draw_x, draw_y, other.target_x, other.target_y);
                
                repeat (_distance)
                {
                    scr_temp_effect_update(other.object_index, id, "EVS", 2, 4, 5);
                    scr_temp_effect_update(other.object_index, id, "CTA", 2, 4, 5);
                }
            }
        }
    }
    
    target_x = owner.draw_x;
    target_y = owner.draw_y;
    first_move = false;
}

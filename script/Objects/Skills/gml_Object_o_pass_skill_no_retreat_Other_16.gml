event_inherited();

if (!instance_exists(owner))
    exit;

if (is_open)
{
    if (is_enemy_skill || scr_is_weapon_type_any_hand("spear"))
    {
        __dsDebuggerMapClear(data);
        
        if (!first_move)
        {
            if (update_coordinate)
            {
                target_x = owner.draw_x;
                target_y = owner.draw_y;
            }
            
            if (owner.x == target_x && owner.y == target_y)
            {
                scr_effect_update(6179, owner, 4, 3, true);
            }
            else
            {
                with (o_b_no_retreat)
                {
                    if (target.id == other.owner.id)
                        instance_destroy();
                }
            }
        }
    }
}

first_move = false;
target_x = owner.draw_x;
target_y = owner.draw_y;
update_coordinate = false;

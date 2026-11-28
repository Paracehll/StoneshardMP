if (instance_exists(owner) && instance_exists(target))
{
    scr_skill_call_buff(6064, owner);
    scr_skill_call_passive(6435, owner);
    
    with (owner)
    {
        scr_movementDust(263, other.target, false);
        
        if (is_player())
        {
            if (x < o_floor_target.x)
                image_xscale = 1;
            else
                image_xscale = -1;
            
            scr_change_coordinat(other.target.x, other.target.y);
            scr_skill_call_buff(6102);
            scr_skill_call_buff(8012);
            scr_skill_call_buff(1663);
        }
        else
        {
            var _array = skill_move_coords;
            
            if (_array != -4)
                scr_change_coordinat(_array[0], _array[1]);
        }
    }
    
    with (o_fogrender)
        event_user(2);
    
    with (instance_create_depth(owner.x, owner.y, 0, o_keeping_distance_mark))
    {
        owner = other.owner;
        dir = point_direction(x + 13, y + 13, scr_round_cell(mouse_x) + 13, scr_round_cell(mouse_y) + 13);
    }
}

event_inherited();

with (o_player)
    alarm[1] /= 2;

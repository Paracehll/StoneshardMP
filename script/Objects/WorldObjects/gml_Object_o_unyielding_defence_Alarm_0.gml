if (instance_exists(owner) && instance_exists(target))
{
    with (owner)
    {
        if (is_player())
        {
            scr_setside(6999);
            scr_change_coordinat(other.target.x, other.target.y);
            scr_skill_call_buff(6102);
            scr_skill_call_buff(1663);
            
            with (o_fogrender)
                event_user(2);
        }
        else
        {
            var _array = skill_move_coords;
            
            if (_array != -4)
                scr_change_coordinat(skill_move_coords[0], skill_move_coords[1]);
        }
        
        scr_effect_create(2576, 8, id, id, 0, 1);
    }
}

event_inherited();

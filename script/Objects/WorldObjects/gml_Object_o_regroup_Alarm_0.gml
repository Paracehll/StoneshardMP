if (instance_exists(owner) && instance_exists(target))
{
    with (owner)
    {
        if (is_player())
        {
            scr_setside(6999);
            scr_change_coordinat(other.target.x, other.target.y);
            scr_skill_call_buff(6102);
            scr_skill_call_buff(8012);
            scr_skill_call_buff(1663);
        }
        else
        {
            var _mass = skill_regroup_coords;
            
            if (_mass != -4 && _mass[0] != -1)
                scr_change_coordinat(x + _mass[0], y + _mass[1]);
        }
        
        scr_effect_create(6080, 10, id, id);
    }
}

event_inherited();

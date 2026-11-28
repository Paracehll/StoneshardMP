with (o_skill_aoe_zone)
{
    if (main_owner == other.owner)
    {
        var _target = scr_tile_get_instance(x, y);
        
        if (instance_is(_target, 3804))
        {
            if (scr_instance_exists_in_list(5922, _target.buffs) || scr_instance_exists_in_list(5926, _target.buffs))
            {
                other.MPcost *= 0.6;
                break;
            }
        }
    }
}

event_inherited();

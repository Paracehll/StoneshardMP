var _middle_aoe_id = -4;

with (o_skill_aoe_zone)
{
    if (main_owner == other.owner && is_middle)
    {
        _middle_aoe_id = id;
        instance_create_depth(x, y, 0, o_schism_middle_cell);
        break;
    }
}

with (o_skill_aoe_zone)
{
    if (main_owner == other.owner)
    {
        if (is_visible(main_owner))
        {
            if (id != _middle_aoe_id)
                distance_from_middle = scr_tile_distance(id, _middle_aoe_id, 1);
            
            alarm[1] = 3 - distance_from_middle;
        }
    }
    else
    {
        alarm[1] = 1;
    }
}

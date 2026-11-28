if (is_visible(owner))
{
    with (o_skill_aoe_zone)
    {
        if (main_owner == other.owner)
        {
            visible = false;
            alarm[1] = clamp(scr_tile_distance(main_owner, id) * 3, 1, 9);
        }
    }
}
else
{
    event_inherited();
}

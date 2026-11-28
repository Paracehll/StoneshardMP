event_inherited();

if (!is_player(owner))
{
    with (o_schism)
    {
        if (instance_exists(target))
        {
            point_x = target.x;
            point_y = target.y;
        }
    }
}

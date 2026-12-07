var _is_execute = is_execute;
event_inherited();

if (!_is_execute && !is_player(owner))
{
    with (o_magma_rain)
    {
        if (instance_exists(target))
        {
            point_x = target.x;
            point_y = target.y;
        }
    }
}

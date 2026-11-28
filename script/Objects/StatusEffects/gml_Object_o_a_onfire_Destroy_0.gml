event_inherited();
var _is_exist = false;

if (instance_exists(o_controller))
{
    with (target)
    {
        if (HP > 0)
            _is_exist = true;
    }
}

if (!_is_exist && instance_exists(o_player))
{
    with (scr_create_fire_on_tile(x, y, target))
    {
        loop_start = 3;
        loop_end = 11;
    }
}

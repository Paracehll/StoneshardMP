event_inherited();
var _buff = -4;

with (target)
{
    if (variable_instance_exists(id, "size"))
    {
        if (size != "tiny" && size != "giant")
        {
            if (scr_chance_value(100 - EVS))
                _buff = scr_create_debuff_net(id, id, 4);
        }
    }
}

if (!_buff)
{
    with (scr_loot(4477, x, y, 100))
        ds_map_set(data, "Duration", 4);
}

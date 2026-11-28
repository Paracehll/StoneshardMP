event_inherited();

if (always_visible)
{
    visible = true;
}
else
{
    visible = false;
    var _target = scr_tile_get_instance(o_floor_target.x, o_floor_target.y, 0, 0);
    
    if (_target)
    {
        if (instance_exists(_target))
        {
            if (object_is_ancestor(_target.object_index, o_enemy))
            {
                if (scr_instance_exists_in_list(5912, _target.buffs))
                    visible = true;
            }
        }
    }
}

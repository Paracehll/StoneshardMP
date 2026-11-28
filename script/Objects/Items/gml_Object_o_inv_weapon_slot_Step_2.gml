var col = instance_position(x + (sprite_width / 2), y + (sprite_height / 2), o_inv_slot);

if (col != -4)
{
    with (col)
    {
        if (equipped)
            other.children = id;
    }
}
else
{
    children = -4;
}

is_lock = false;
is_cursed = false;

if (instance_exists(children))
{
    if (!children.equipped)
    {
        children = -4;
    }
    else if (ds_map_find_value(children.data, "is_cursed"))
    {
        is_lock = true;
        is_cursed = true;
    }
}

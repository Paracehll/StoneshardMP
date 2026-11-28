if (instance_exists(target))
{
    if (object_is_ancestor(target.object_index, o_enemy))
    {
        if (target.burning_size == 2)
            sprite_index = s_characidbath_large;
    }
}

scr_set_lt();

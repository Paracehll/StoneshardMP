if (is_activate && duration)
{
    with (target)
    {
        if (object_index == o_hornets)
            scr_simple_damage(id, 2);
        else
            scr_effect_create(5950, 1, id, id);
    }
}

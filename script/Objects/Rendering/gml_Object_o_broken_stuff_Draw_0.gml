scr_draw_self_stuff();
scr_draw_self_effect_hit();

if (!is_execute)
{
    if (object_is_ancestor(object_index, o_broken_stuff))
    {
        if (can_broke)
            scr_highlight_ext(sprlight, true);
    }
    else
    {
        scr_highlight();
    }
}

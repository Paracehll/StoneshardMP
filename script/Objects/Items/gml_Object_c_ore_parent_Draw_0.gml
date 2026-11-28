if (!is_execute && !image_speed)
{
    event_perform_object(c_container, ev_draw, ev_draw_normal);
}
else
{
    scr_draw_self_stuff();
    scr_draw_self_effect_hit();
}

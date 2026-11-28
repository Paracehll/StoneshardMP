if (!hover)
    exit;

with (o_floor_target)
{
    i_id = other.owner;
    path = scr_get_path_mp(i_id);
    event_perform(ev_mouse, ev_global_left_press);
}

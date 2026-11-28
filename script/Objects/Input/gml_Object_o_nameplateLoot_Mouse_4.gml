if (!hover)
    exit;

with (owner)
{
    var _in_focus_previous = in_focus;
    loot_target = id;
    in_focus = true;
    event_perform(ev_mouse, ev_left_press);
    in_focus = _in_focus_previous;
}

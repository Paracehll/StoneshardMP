if (instance_exists(o_dialogue) || scr_is_cutscene() || !is_activate)
    exit;

var _collision = false;

with (o_player)
{
    if (position_meeting(x, y, other.id))
        _collision = true;
}

if (_collision && (!is_method(condition_function) || condition_function()))
{
    target = o_player.id;
    event_user(1);
    target = -4;
}

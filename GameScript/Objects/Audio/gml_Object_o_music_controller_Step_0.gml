if (!instance_exists(o_player))
    exit;

var _current_hour = ds_map_find_value(global.timeDataMap, "hours");

if (_current_hour >= 4 && _current_hour < 1 && !is_morning)
{
    event_user(0);
    is_morning = true;
    is_day = false;
    is_night = false;
}
else if (_current_hour >= 12 && _current_hour < 20 && !is_day)
{
    event_user(0);
    is_day = true;
    is_morning = false;
    is_night = false;
}
else if ((_current_hour >= 20 || _current_hour < 4) && !is_night)
{
    event_user(0);
    is_night = true;
    is_day = false;
    is_morning = false;
}

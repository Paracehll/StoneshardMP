event_inherited();
var _is_triggered = false;

with (owner)
{
    var _murk_exist = false;
    
    with (o_murk_walk)
    {
        if (owner == other.id)
            _murk_exist = true;
    }
    
    if (!_murk_exist)
    {
        if (HP <= (max_hp * 0.33) && __is_undefined(ds_map_find_value(data, "murkgrace_limit_trigger_2")))
        {
            ds_map_set(data, "murkgrace_limit_trigger_2", true);
            _is_triggered = true;
        }
        else if (HP <= (max_hp * 0.66) && __is_undefined(ds_map_find_value(data, "murkgrace_limit_trigger_1")))
        {
            ds_map_set(data, "murkgrace_limit_trigger_1", true);
            _is_triggered = true;
        }
    }
}

if (_is_triggered)
    event_user(3);

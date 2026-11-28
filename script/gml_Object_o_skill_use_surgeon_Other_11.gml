if (interact_id == -4)
    interact_id = instance_position(global.guiMouseX, global.guiMouseY, o_character_skeleton_progressbar);

var _keyMap = "N/A";
var _success = false;

with (interact_id)
{
    if (!disabled)
    {
        if (enter)
        {
            scr_guiInteractiveEventPerform(id, 1);
            scr_guiInteractiveEventPerform(id, 0);
        }
        
        _keyMap = keyMap;
        _success = true;
    }
}

if (_success)
{
    heal = scr_consum_get_attribute_from_tables(ds_map_find_value(parent, "idName"), "Condition");
    scr_consum_use(parent);
    scr_characterStatsUpdateAdd("usedSurgeon", 1);
    
    with (o_player)
    {
        var _condition = ds_map_find_value_ext(Body_Parts_map, _keyMap, -4);
        
        if (_condition != -4)
        {
            var _changeValue = min(other.heal, 100 - _condition);
            ds_map_set(Body_Parts_map, _keyMap, min(100, _condition + _changeValue));
            scr_pain_change(id, power(_changeValue, 0.8 + (_changeValue * 0.005)));
        }
    }
    
    event_user(0);
}

interact_id = -4;

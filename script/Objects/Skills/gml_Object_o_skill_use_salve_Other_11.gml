if (interact_id == -4)
    interact_id = instance_position(global.guiMouseX, global.guiMouseY, o_character_skeleton_progressbar);

var _keyMap = "N/A";
var _injury = false;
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
        
        for (var _i = 1; _i <= 3; _i++)
        {
            if (scr_instance_exists_in_list(__asset_get_index("o_db_inj_" + keyMap + string(_i)), o_player.buffs))
            {
                _injury = true;
                break;
            }
        }
    }
}

if (_success)
{
    var _changeValue = scr_consum_get_attribute_from_tables(ds_map_find_value(parent, "idName"), "Condition") * (_injury ? 0.5 : 1);
    scr_consum_use(parent);
    
    with (o_player)
    {
        var _condition = ds_map_find_value_ext(Body_Parts_map, _keyMap, -4);
        
        if (_condition != -4)
        {
            ds_map_set(Body_Parts_map, _keyMap, min(100, _condition + _changeValue));
            
            with (instance_create_depth(x, y - 26 - 13, 0, o_gui_animation))
                charges = 2;
        }
    }
    
    event_user(0);
}

interact_id = -4;

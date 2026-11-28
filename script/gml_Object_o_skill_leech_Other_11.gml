if (interact_id == -4)
    interact_id = instance_position(global.guiMouseX, global.guiMouseY, o_character_skeleton_progressbar);

var _success = false;
var _change_value = scr_consum_get_attribute_from_tables(ds_map_find_value(parent, "idName"), "Condition");

with (interact_id)
{
    if (!disabled)
    {
        var _keyMap = keyMap;
        var _asset = __asset_get_index("o_b_leech_" + _keyMap);
        
        if (!scr_instance_exists_in_list(_asset, o_player.buffs))
        {
            scr_effect_create(_asset, 30);
            
            if (enter)
            {
                scr_guiInteractiveEventPerform(id, 1);
                scr_guiInteractiveEventPerform(id, 0);
            }
            
            with (o_player)
            {
                var _condition = ds_map_find_value_ext(Body_Parts_map, _keyMap, -4);
                
                if (_condition != -4)
                    ds_map_set(Body_Parts_map, _keyMap, min(100, _condition + _change_value));
            }
            
            _success = true;
        }
    }
}

if (_success)
{
    scr_consum_use(parent);
    event_user(0);
}

interact_id = -4;

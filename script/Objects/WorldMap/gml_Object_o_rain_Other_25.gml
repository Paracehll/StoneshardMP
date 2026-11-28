var _active = ds_map_find_value(global.weatherDataMap, "active");
var _phase = ds_map_find_value(global.weatherDataMap, "phase");

if (_active && _phase)
{
    if (ds_map_find_value(global.weatherDataMap, "thunderstorm"))
    {
        if (scr_chance_value(10, scr_chance_value(5)))
        {
            var _roomType = __asset_get_index(scr_globaltile_get("room_type"));
            
            if (_phase == 2 && _roomType != 114 && _roomType != 142 && _roomType != 143 && _roomType != 115)
            {
                var _xx = global.cameraX + irandom(global.cameraWidth);
                var _yy = global.cameraY + irandom(global.cameraHeight - 78);
                
                if (astar_get_cell(o_controller.newgrid, _xx div 26, _yy div 26) != -1)
                    instance_create_depth(_xx, _yy, 0, o_lighting);
            }
        }
    }
    
    if (_phase == 2 || ds_map_find_value(global.weatherDataMap, "phaseProgress") >= 0.25)
    {
        with (o_unit)
        {
            if (state != "transition" && !scr_isNearTree(grid_x, grid_y))
            {
                var _fireID = scr_instance_exists_in_list(5912);
                
                if (_fireID)
                {
                    _fireID.duration--;
                }
                else
                {
                    var _wetID = scr_instance_exists_in_list(5933);
                    
                    if (!_wetID)
                    {
                        if (!scr_campfire_is_near(id))
                            scr_effect_create(5933, 2, id, id);
                    }
                    else
                    {
                        with (_wetID)
                            changeDuration(2, true);
                    }
                }
            }
        }
    }
}

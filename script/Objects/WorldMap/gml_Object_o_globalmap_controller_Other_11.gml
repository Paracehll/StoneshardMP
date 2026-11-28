BypassTheMap(function(arg0, arg1)
{
    var glTile = ds_grid_get(global.terrainGrid, arg0, arg1);
    
    if (arg0 <= 1 || arg1 <= 1 || arg0 >= (global.worldWidth - 2) || arg1 >= (global.worldHeight - 2))
        ds_map_set(glTile, "Collision", true);
});
scr_glmap_createObjects();
var showTime = (current_time - countTime) / 1000;
countTime = current_time;
__show_debug_message("Cпавн объектов:" + string(showTime));
event_user(2);

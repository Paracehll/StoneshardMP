with (o_globalmap_editor_osbrook)
    event_user(0);

with (o_globalmap_editor_mannshire)
    event_user(0);

with (o_globalmap_editor_brynn)
    event_user(0);

with (o_globalmap_editor_location)
    event_user(0);

with (o_globalmap_structure)
    event_user(0);

var tl = global.border_tl;
var dr = global.border_dr;
ResizeGrid(tl.x, tl.y, dr.x, dr.y, global.terrainGrid);
ResizeGrid(tl.x, tl.y, dr.x, dr.y, roadCollision);
ResizeGrid(tl.x, tl.y, dr.x, dr.y, customTreeWeight);
scr_globalmapBatchResize();
global.astarCaravanGrid = astar_grid_create(0, 0, ds_grid_width(global.terrainGrid) * 3, ds_grid_height(global.terrainGrid) * 3, 1, 1, 1000000);
global.astarCartGrid = astar_grid_create(0, 0, ds_grid_width(global.terrainGrid) * 3, ds_grid_height(global.terrainGrid) * 3, 1, 1, 1000000);
var size = ds_list_size(zoneGridList);

for (var i = 0; i < size; i++)
{
    var obj = ds_list_find_value(zoneGridList, i);
    obj[1] = ResizeGrid(tl.x, tl.y, dr.x, dr.y, obj[1]);
}

global.worldWidth = ds_grid_width(global.terrainGrid);
global.worldHeight = ds_grid_height(global.terrainGrid);
global.glmapStartX = 2;
global.glmapStartY = 2;
global.glmapEndX = global.worldWidth - 3;
global.glmapEndY = global.worldHeight - 3;
global.roadCollisionGrid = astar_grid_create(0, 0, global.worldWidth, global.worldHeight, 1, 1, 10);
BypassTheMap(function(arg0, arg1)
{
    var glTile = ds_grid_get(global.terrainGrid, arg0, arg1);
    astar_add_cell(global.roadCollisionGrid, arg0, arg1, irandom_range(2, 6));
    ds_map_set(glTile, "x", arg0);
    ds_map_set(glTile, "y", arg1);
    
    if (ds_map_find_value(glTile, "Biome") == "Mount" || array_get(ds_map_find_value(glTile, "Water"), UnknownEnum.Value_0) != "None")
        astar_add_cell(global.roadCollisionGrid, arg0, arg1);
    
    if (ds_map_find_value(glTile, "Type") != "Wild")
        astar_add_cell(global.roadCollisionGrid, arg0, arg1);
});
global.borderOffsetPoint = global.border_tl;
global.border_tl = new Vector2(0, 0);
global.border_dr = new Vector2(global.worldWidth, global.worldHeight);
var showTime = (current_time - countTime) / 1000;
countTime = current_time;
__show_debug_message("Ресайз глобалки:" + string(showTime));
event_user(0);

enum UnknownEnum
{
    Value_0
}

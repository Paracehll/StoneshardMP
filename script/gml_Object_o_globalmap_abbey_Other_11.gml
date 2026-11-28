var _x = x div 52;
var _y = y div 52;
array_set(ds_map_find_value(ds_grid_get(global.terrainGrid, _x, _y), "Road"), UnknownEnum.Value_0, "Road");
mp_grid_add_cell(global.roadCollisionGrid, _x, _y);
var searchindex = -1;
var roadCoord = undefined;

do
{
    var stp = abs(searchindex);
    
    for (var i = searchindex; i < stp; i++)
    {
        for (var j = searchindex; j < stp; j++)
        {
            var newX = _x + i;
            var newY = _y + j;
            
            if ((i == 0 && j == 0) || newX <= 0 || newX > (global.worldWidth - 1) || newY <= 0 || newY > (global.worldHeight - 1))
                continue;
            
            var isRoad = false;
            
            if (ds_map_find_value(ds_grid_get(global.terrainGrid, newX, newY), "Type") == "Wild")
                isRoad = scr_glmap_hasRoad(newX, newY);
            
            if (isRoad)
            {
                roadCoord = new Vector2(newX, newY);
                break;
            }
        }
    }
    
    searchindex--;
}
until (is_struct(roadCoord));

enum UnknownEnum
{
    Value_0
}

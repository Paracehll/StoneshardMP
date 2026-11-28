var connector = array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, gridX, gridY), "Road"), UnknownEnum.Value_3);
var glTile = ds_grid_get(global.terrainGrid, gridX, gridY);
array_set(ds_map_find_value(glTile, "Road"), UnknownEnum.Value_1, false);
array_set(connector, UnknownEnum.Value_0, false);
array_set(ds_map_find_value(glTile, "Road"), UnknownEnum.Value_2, false);
array_set(connector, UnknownEnum.Value_1, false);
array_set(ds_map_find_value(ds_grid_get(global.terrainGrid, gridX + 1, gridY), "Road"), UnknownEnum.Value_2, false);
array_set(connector, UnknownEnum.Value_2, false);
array_set(ds_map_find_value(ds_grid_get(global.terrainGrid, gridX, gridY + 1), "Road"), UnknownEnum.Value_1, false);
array_set(connector, UnknownEnum.Value_3, false);

if (owner == "None")
{
    array_set(ds_map_find_value(ds_grid_get(global.terrainGrid, gridX, gridY), "Road"), UnknownEnum.Value_1, 0);
    array_set(ds_map_find_value(ds_grid_get(global.terrainGrid, gridX, gridY), "Road"), UnknownEnum.Value_2, 0);
    array_set(ds_map_find_value(ds_grid_get(global.terrainGrid, gridX, gridY + 1), "Road"), UnknownEnum.Value_1, 0);
    array_set(ds_map_find_value(ds_grid_get(global.terrainGrid, gridX + 1, gridY), "Road"), UnknownEnum.Value_2, 0);
    exit;
}

array_set(ds_map_find_value(ds_grid_get(global.terrainGrid, gridX, gridY), "Road"), UnknownEnum.Value_0, "Road");

if (owner != "None" && owner != -4)
{
    var _owner = scr_glmap_getLocation(owner);
    var _ownerConnectors = array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, _owner.x, _owner.y), "Road"), UnknownEnum.Value_3);
    var _arrayLen = array_length(_ownerConnectors);
    var _ownerPointArray = array_create(0);
    
    if (!__is_undefined(_ownerConnectors))
    {
        for (var i = 0; i < _arrayLen; i++)
        {
            if (_ownerConnectors[i])
            {
                switch (i)
                {
                    case UnknownEnum.Value_0:
                        array_push(_ownerPointArray, new Vector2(0, -1));
                        break;
                    
                    case UnknownEnum.Value_1:
                        array_push(_ownerPointArray, new Vector2(-1, 0));
                        break;
                    
                    case UnknownEnum.Value_2:
                        array_push(_ownerPointArray, new Vector2(1, 0));
                        break;
                    
                    case UnknownEnum.Value_3:
                        array_push(_ownerPointArray, new Vector2(0, 1));
                        break;
                }
            }
        }
    }
    
    _arrayLen = array_length(_ownerPointArray);
    
    if (_arrayLen > 0)
    {
        var _path = path_add();
        var _distanceMin = 99999;
        var _pointX = -1;
        var _pointY = -1;
        
        for (var i = 0; i < _arrayLen; i++)
        {
            var _targetPointX = _owner.x + _ownerPointArray[i].x;
            var _targetPointY = _owner.y + _ownerPointArray[i].y;
            astar_grid_path_simple(global.roadCollisionGrid, _path, gridX, gridY, _targetPointX, _targetPointY, false);
            var _pathDistance = path_get_number(_path);
            
            if (_pathDistance > 0 && _distanceMin > _pathDistance)
            {
                _distanceMin = _pathDistance;
                _pointX = _targetPointX;
                _pointY = _targetPointY;
            }
        }
        
        path_delete(_path);
        
        if (_pointX != -1 && _pointY != -1)
        {
            o_globalmap_controller.BuildRoad(gridX, gridY, _pointX, _pointY);
            var _ownerEnd = scr_globaltile_get("Owner", _owner.x, _owner.y);
            var _ownerEndCoord = scr_globaltile_get("OwnerCoord", _owner.x, _owner.y);
            ds_map_set(ds_grid_get(global.terrainGrid, gridX, gridY), "Owner", _ownerEnd);
            ds_map_set(ds_grid_get(global.terrainGrid, gridX, gridY), "OwnerCoord", _ownerEndCoord);
            astar_add_cell(global.roadCollisionGrid, gridX, gridY);
        }
    }
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3
}

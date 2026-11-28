function scr_globalmapBatchCreateGridPaper(arg0)
{
    var _grid = __dsDebuggerGridCreate(global.worldWidth, global.worldHeight);
    ds_grid_clear(_grid, -4);
    
    for (var _i = 0; _i < global.worldWidth; _i++)
    {
        for (var _j = 0; _j < global.worldHeight; _j++)
        {
            var _layersArray = ds_map_find_value(ds_grid_get(global.terrainGrid, _i, _j), "SpriteLayers");
            var _spritesList = _layersArray[arg0];
            var _spritesListSize = ds_list_size(_spritesList);
            var _globalX = _i * 52;
            var _globalY = _j * 52;
            var _array = [];
            
            for (var _k = 0; _k < _spritesListSize; _k++)
            {
                var _spriteDataArray = ds_list_find_value(_spritesList, _k);
                var _spriteName = sprite_get_name(_spriteDataArray[UnknownEnum.Value_2]);
                var _spriteIndex = __asset_get_index(_spriteName + "_paper");
                
                if (_spriteIndex != -1)
                    array_push(_array, _spriteIndex, _spriteDataArray[UnknownEnum.Value_4], _globalX + _spriteDataArray[UnknownEnum.Value_0], _globalY + _spriteDataArray[UnknownEnum.Value_1], _spriteDataArray[UnknownEnum.Value_5], _spriteDataArray[UnknownEnum.Value_6]);
            }
            
            if (array_length(_array) > 0)
                ds_grid_set(_grid, _i, _j, _array);
        }
    }
    
    return _grid;
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_4 = 4,
    Value_5,
    Value_6
}

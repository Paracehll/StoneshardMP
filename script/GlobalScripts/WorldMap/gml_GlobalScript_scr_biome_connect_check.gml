function scr_biome_connect_check()
{
    var start = 0;
    var k = 0;
    __dsDebuggerListClear(placelist);
    __dsDebuggerListClear(decallist);
    var _borderStart = 2;
    var _decalBorder = -2;
    var _borderEnd = 10;
    var _startX = _decalBorder;
    var _endX = _borderEnd;
    var _startY = _borderStart;
    var _endY = (room_height / 26) - _borderStart;
    var _placeListStart = _borderStart;
    var _step = 0;
    var _diffCells = 0;
    
    for (var j = _startY; j < _endY; j++)
    {
        _step++;
        
        if (_step > 1)
        {
            _step = 0;
            _diffCells = clamp(_diffCells + choose(-1, 1), -3, 3);
        }
        
        for (var i = _startX; i < (_endX + _diffCells); i++)
        {
            if (astar_get_cell(o_controller.newgrid, i, j) == 0 && ds_grid_get(markerCollisionGrid, i, j) == 0)
            {
                ds_list_add(decallist, i * 26, j * 26);
                
                if (i >= _placeListStart)
                    ds_list_add(placelist, i * 26, j * 26);
            }
        }
    }
    
    placelistSize = ds_list_size(placelist) div 2;
    decallistSize = ds_list_size(decallist) div 2;
    neighbourtile = __asset_get_index(scr_globaltile_get("room_type", global.playerGridX - 1, global.playerGridY));
    scr_biome_connet_generation();
    __dsDebuggerListClear(placelist);
    __dsDebuggerListClear(decallist);
    _startX = _borderStart;
    _endX = (room_width / 26) - _borderStart;
    _startY = _decalBorder;
    _endY = _borderEnd;
    _placeListStart = _borderStart;
    _step = 0;
    _diffCells = 0;
    
    for (var i = _startX; i < _endX; i++)
    {
        _step++;
        
        if (_step > 1)
        {
            _step = 0;
            _diffCells = clamp(_diffCells + choose(-1, 1), -3, 3);
        }
        
        for (var j = _startY; j < (_endY + _diffCells); j++)
        {
            if (astar_get_cell(o_controller.newgrid, i, j) == 0 && ds_grid_get(markerCollisionGrid, i, j) == 0)
            {
                ds_list_add(decallist, i * 26, j * 26);
                
                if (j >= _placeListStart)
                    ds_list_add(placelist, i * 26, j * 26);
            }
        }
    }
    
    placelistSize = ds_list_size(placelist) div 2;
    decallistSize = ds_list_size(decallist) div 2;
    neighbourtile = __asset_get_index(scr_globaltile_get("room_type", global.playerGridX, global.playerGridY - 1));
    scr_biome_connet_generation();
    __dsDebuggerListClear(placelist);
    __dsDebuggerListClear(decallist);
    _startX = (room_width / 26) - _borderEnd;
    _endX = (room_width / 26) - _decalBorder;
    _startY = _borderStart;
    _endY = (room_height / 26) - _borderStart;
    var _placeListEnd = (room_width / 26) - _borderStart;
    _step = 0;
    _diffCells = 0;
    
    for (var j = _startY; j < _endY; j++)
    {
        _step++;
        
        if (_step > 1)
        {
            _step = 0;
            _diffCells = clamp(_diffCells + choose(-1, 1), -3, 3);
        }
        
        var i = _startX - _diffCells;
        
        while (i < _endX)
        {
            if (astar_get_cell(o_controller.newgrid, i, j) == 0 && ds_grid_get(markerCollisionGrid, i, j) == 0)
            {
                ds_list_add(decallist, i * 26, j * 26);
                
                if (i < _placeListEnd)
                    ds_list_add(placelist, i * 26, j * 26);
            }
            
            i++;
        }
    }
    
    placelistSize = ds_list_size(placelist) div 2;
    decallistSize = ds_list_size(decallist) div 2;
    neighbourtile = __asset_get_index(scr_globaltile_get("room_type", global.playerGridX + 1, global.playerGridY));
    scr_biome_connet_generation();
    __dsDebuggerListClear(placelist);
    __dsDebuggerListClear(decallist);
    _startX = _borderStart;
    _endX = (room_width / 26) - _borderStart;
    _startY = (room_height / 26) - _borderEnd;
    _endY = (room_height / 26) - _decalBorder;
    _placeListEnd = (room_height / 26) - _borderStart;
    _step = 0;
    _diffCells = 0;
    
    for (var i = _startX; i < _endX; i++)
    {
        _step++;
        
        if (_step > 1)
        {
            _step = 0;
            _diffCells = clamp(_diffCells + choose(-1, 1), -3, 3);
        }
        
        var j = _startY - _diffCells;
        
        while (j < _endY)
        {
            if (astar_get_cell(o_controller.newgrid, i, j) == 0 && ds_grid_get(markerCollisionGrid, i, j) == 0)
            {
                ds_list_add(decallist, i * 26, j * 26);
                
                if (j < _placeListEnd)
                    ds_list_add(placelist, i * 26, j * 26);
            }
            
            j++;
        }
    }
    
    placelistSize = ds_list_size(placelist) div 2;
    decallistSize = ds_list_size(decallist) div 2;
    neighbourtile = __asset_get_index(scr_globaltile_get("room_type", global.playerGridX, global.playerGridY + 1));
    scr_biome_connet_generation();
}

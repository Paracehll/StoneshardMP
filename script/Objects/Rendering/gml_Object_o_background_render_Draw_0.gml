var _redrawIndexStart = -1;
var _redrawIndexEnd = -1;

if (!ds_list_empty(decalsPendingList))
{
    var _decalsPendingListSize = ds_list_size(decalsPendingList);
    _redrawIndexStart = ds_list_size(decalsList);
    _redrawIndexEnd = _redrawIndexStart + _decalsPendingListSize;
    
    for (var _i = 0; _i < _decalsPendingListSize; _i++)
        ds_list_add(decalsList, ds_list_find_value(decalsPendingList, _i));
    
    __dsDebuggerListClear(decalsPendingList);
}

if (!ds_list_empty(decalsList))
{
    if (!surface_exists(surface))
    {
        surface = surface_create(room_width, room_height);
        surface_set_target(surface);
        draw_clear_alpha(c_black, 0);
        __surface_reset_target();
        _redrawIndexStart = 0;
        _redrawIndexEnd = ds_list_size(decalsList);
    }
}

if (_redrawIndexStart != -1 && _redrawIndexEnd != -1)
{
    surface_set_target(surface);
    gpu_set_blendmode_normal(100);
    
    for (var _i = _redrawIndexStart; _i < _redrawIndexEnd; _i++)
        scr_bgRenderDrawSprite(ds_list_find_value(decalsList, _i));
    
    gpu_set_blendmode_normal(0);
    __surface_reset_target();
}

if (surface != -1)
{
    gpu_set_blendmode_normal(101);
    scr_drawSurfaceClipped(surface, 0, 0, global.cameraX, global.cameraY, global.cameraX + global.cameraWidth, global.cameraY + global.cameraHeight);
    gpu_set_blendmode_normal(0);
}

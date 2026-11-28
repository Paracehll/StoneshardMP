function scr_dungeonSetCanvasGrid(arg0, arg1, arg2, arg3, arg4)
{
    var _canvasGrid = o_dungeon_controller.canvasGrid;
    var _tile = ds_grid_get(_canvasGrid, arg0, arg1);
    
    if (_tile != 0 && !__is_undefined(_tile))
    {
        if (arg4 == "Collision" && _tile.Type == "Free")
            exit;
        
        _tile.Type = arg4;
    }
    else
    {
        ds_grid_set(_canvasGrid, arg0, arg1, new ctr_tileStruct(arg4, arg2, arg3));
    }
}

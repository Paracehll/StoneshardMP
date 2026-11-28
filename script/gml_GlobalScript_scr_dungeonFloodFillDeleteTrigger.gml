function scr_dungeonFloodFillDeleteTrigger(arg0, arg1, arg2)
{
    var _whiteList = o_dungeon_controller.whiteListObjects;
    var _stack = ds_stack_create();
    ds_stack_push(_stack, [arg1, arg2]);
    
    while (!ds_stack_empty(_stack))
    {
        var _coord = ds_stack_pop(_stack);
        var _x = _coord[0];
        var _y = _coord[1];
        scr_dungeonObjectInTileAllDestroy(arg0, _x, _y, _whiteList, true, true);
        
        if (scr_dungeonIsDeleteTile(arg0, _x - 1, _y))
            ds_stack_push(_stack, [_x - 1, _y]);
        
        if (scr_dungeonIsDeleteTile(arg0, _x + 1, _y))
            ds_stack_push(_stack, [_x + 1, _y]);
        
        if (scr_dungeonIsDeleteTile(arg0, _x, _y - 1))
            ds_stack_push(_stack, [_x, _y - 1]);
        
        if (scr_dungeonIsDeleteTile(arg0, _x, _y + 1))
            ds_stack_push(_stack, [_x, _y + 1]);
    }
    
    ds_stack_destroy(_stack);
}

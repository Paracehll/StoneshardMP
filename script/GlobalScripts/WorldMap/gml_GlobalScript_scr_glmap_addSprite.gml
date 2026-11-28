function scr_glmap_addSprite(arg0, arg1, arg2, arg3, arg4 = 0, arg5 = 1, arg6 = 1, arg7 = 0)
{
    var _batch = -4;
    var _batchPaper = -4;
    
    switch (arg3)
    {
        case UnknownEnum.Value_0:
            _batch = global.glmapBatchGridSnow;
            break;
        
        case UnknownEnum.Value_1:
            _batch = global.glmapBatchGridSteppe;
            break;
        
        case UnknownEnum.Value_4:
            _batch = global.glmapBatchGridSea;
            _batchPaper = global.glmapBatchGridPaperSea;
            break;
        
        case UnknownEnum.Value_3:
            _batch = global.glmapBatchGridWater;
            _batchPaper = global.glmapBatchGridPaperWater;
            break;
        
        case UnknownEnum.Value_5:
            _batch = global.glmapBatchGridRoad;
            _batchPaper = global.glmapBatchGridPaperRoad;
            break;
        
        case UnknownEnum.Value_7:
            _batch = global.glmapBatchGridTree;
            _batchPaper = global.glmapBatchGridPaperTree;
            break;
        
        case UnknownEnum.Value_8:
            _batch = global.glmapBatchGridEncounter;
            _batchPaper = global.glmapBatchGridPaperEncounter;
            break;
        
        case UnknownEnum.Value_10:
            _batch = global.glmapBatchGridSingleTree;
            _batchPaper = global.glmapBatchGridPaperSingleTree;
            break;
        
        case UnknownEnum.Value_9:
            _batch = global.glmapBatchGridLight;
            break;
        
        case UnknownEnum.Value_12:
            _batch = global.glmapBatchGridBorders;
            break;
    }
    
    arg4 = scr_normalizeImageIndex(arg2, arg4);
    var borderLeft = global.border_tl.x;
    var borderTop = global.border_tl.y;
    var _x = arg0 % 52;
    var _y = arg1 % 52;
    arg0 = arg0 div 52;
    arg1 = arg1 div 52;
    arg0 = clamp(arg0, 0, global.worldWidth - 1);
    arg1 = clamp(arg1, 0, global.worldHeight - 1);
    
    if (_batch != -4)
    {
        var _batchTileArray = ds_grid_get(_batch, arg0, arg1);
        
        if (!is_array(_batchTileArray))
            _batchTileArray = [];
        
        array_push(_batchTileArray, arg2, arg4, ((arg0 - borderLeft) * 52) + _x, ((arg1 - borderTop) * 52) + _y, arg5, arg6);
        ds_grid_set(_batch, arg0, arg1, _batchTileArray);
    }
    
    if (_batchPaper != -4)
    {
        var _batchPaperTileArray = ds_grid_get(_batchPaper, arg0, arg1);
        
        if (!is_array(_batchPaperTileArray))
            _batchPaperTileArray = [];
        
        var _spriteName = sprite_get_name(arg2);
        arg2 = __asset_get_index(_spriteName + "_paper");
        
        if (arg2 != -1)
            array_push(_batchPaperTileArray, arg2, arg4, ((arg0 - borderLeft) * 52) + _x, ((arg1 - borderTop) * 52) + _y, arg5, arg6);
        
        if (array_length(_batchPaperTileArray) > 0)
            ds_grid_set(_batchPaper, arg0, arg1, _batchPaperTileArray);
    }
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_3 = 3,
    Value_4,
    Value_5,
    Value_7 = 7,
    Value_8,
    Value_9,
    Value_10,
    Value_12 = 12
}

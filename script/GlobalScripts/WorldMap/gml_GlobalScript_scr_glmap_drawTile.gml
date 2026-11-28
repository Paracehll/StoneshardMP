function scr_glmap_drawTile(arg0, arg1, arg2, arg3, arg4, arg5, arg6 = 1, arg7 = 0, arg8 = 0)
{
    var _worldCell = 52 * arg6;
    
    for (var drawLevel = arg4; drawLevel <= arg5; drawLevel++)
    {
        var _timer = get_timer();
        
        if (drawLevel == UnknownEnum.Value_6 || drawLevel == UnknownEnum.Value_11 || drawLevel == UnknownEnum.Value_2)
        {
            var list;
            
            switch (drawLevel)
            {
                case UnknownEnum.Value_6:
                    list = global.mountList;
                    break;
                
                case UnknownEnum.Value_11:
                    list = global.mountUpList;
                    break;
                
                case UnknownEnum.Value_2:
                    list = global.groundList;
                    break;
            }
            
            var _mountListSize = ds_list_size(list);
            var _borderLeft = arg0 * _worldCell;
            var _borderTop = arg2 * _worldCell;
            var _borderRight = arg1 * _worldCell;
            var _borderBottom = arg3 * _worldCell;
            
            for (var _i = 0; _i < _mountListSize; _i++)
            {
                var _spriteDataArray = ds_list_find_value(list, _i);
                var _spriteX = _spriteDataArray[UnknownEnum.Value_0] * arg6;
                var _spriteY = _spriteDataArray[UnknownEnum.Value_1] * arg6;
                var _spriteIndex = _spriteDataArray[UnknownEnum.Value_2];
                var _imageIndex = _spriteDataArray[UnknownEnum.Value_4];
                var _spriteScaleX = _spriteDataArray[UnknownEnum.Value_5] * arg6;
                var _spriteScaleY = _spriteDataArray[UnknownEnum.Value_6] * arg6;
                var _spriteWidth = sprite_get_width(_spriteIndex) * arg6;
                var _spriteHeight = sprite_get_height(_spriteIndex) * arg6;
                
                if (_spriteX <= _borderRight && _spriteY <= _borderBottom && (_spriteX + _spriteWidth) >= _borderLeft && (_spriteY + _spriteHeight) >= _borderTop)
                    draw_sprite_ext(_spriteIndex, _imageIndex, _spriteX + arg7, _spriteY + arg8, _spriteScaleX, _spriteScaleY, 0, c_white, 1);
            }
        }
        else
        {
            for (var i = arg0; i < arg1; i++)
            {
                for (var j = arg2; j < arg3; j++)
                {
                    var spriteList = ds_map_find_value(ds_grid_get(global.terrainGrid, i, j), "SpriteLayers");
                    var drawSprites = spriteList[drawLevel];
                    
                    if (ds_list_empty(drawSprites))
                        continue;
                    
                    var globalX = i * _worldCell;
                    var globalY = j * _worldCell;
                    
                    for (var g = 0; g < ds_list_size(drawSprites); g++)
                    {
                        var _spriteDataArray = ds_list_find_value(drawSprites, g);
                        var _x = globalX + (_spriteDataArray[UnknownEnum.Value_0] * arg6);
                        var _y = globalY + (_spriteDataArray[UnknownEnum.Value_1] * arg6);
                        var _spriteIndex = _spriteDataArray[UnknownEnum.Value_2];
                        var _imageIndex = _spriteDataArray[UnknownEnum.Value_4];
                        var _spriteScaleX = _spriteDataArray[UnknownEnum.Value_5] * arg6;
                        var _spriteScaleY = _spriteDataArray[UnknownEnum.Value_6] * arg6;
                        draw_sprite_ext(_spriteIndex, _imageIndex, _x + arg7, _y + arg8, 1, 1, 0, c_white, 1);
                    }
                }
            }
        }
    }
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_4 = 4,
    Value_5,
    Value_6,
    Value_11 = 11
}

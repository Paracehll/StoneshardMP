function scr_lightOccludersCollect(arg0, arg1, arg2, arg3)
{
    var _objectsListSize = ds_list_size(arg0);
    var _lightsListSize = ds_list_size(arg1);
    var _instancesList = global.instancesList;
    var _offset = 26;
    var _radius = _offset * 2;
    
    for (var _i = 0; _i < _lightsListSize; _i++)
    {
        with (ds_list_find_value(arg1, _i))
        {
            var _instancesListSize = 0;
            
            if (sprite_exists(sprite_index))
            {
                var _spriteWidth = sprite_width;
                var _spriteHeight = sprite_height;
                var _spriteOffsetX = sprite_xoffset;
                var _spriteOffsetY = sprite_yoffset;
                
                if (image_xscale < 0)
                {
                    _spriteWidth *= -1;
                    _spriteOffsetX = _spriteWidth + _spriteOffsetX;
                }
                
                if (image_yscale < 0)
                {
                    _spriteHeight *= -1;
                    _spriteOffsetY = _spriteHeight + _spriteOffsetY;
                }
                
                var _lightBorderLeft = x - _spriteOffsetX - _offset;
                var _lightBorderTop = y - _spriteOffsetY - _offset;
                var _lightBorderRight = _lightBorderLeft + _spriteWidth + (_offset * 2);
                var _lightBorderBottom = _lightBorderTop + _spriteHeight + (_offset * 2);
                
                for (var _j = 0; _j < _objectsListSize; _j++)
                    _instancesListSize += collision_rectangle_list(_lightBorderLeft, _lightBorderTop, _lightBorderRight, _lightBorderBottom, ds_list_find_value(arg0, _j), false, true, _instancesList, false);
            }
            else
            {
                for (var _j = 0; _j < _objectsListSize; _j++)
                    _instancesListSize += collision_circle_list(x, y, _radius, ds_list_find_value(arg0, _j), false, true, _instancesList, false);
            }
            
            for (var _j = 0; _j < _instancesListSize; _j++)
            {
                with (ds_list_find_value(_instancesList, _j))
                {
                    if (visible && image_alpha > 0)
                    {
                        var _targetOccludersList = (image_alpha == 1) ? arg2 : arg3;
                        var _occluderIndex = ds_list_find_index(_targetOccludersList, id);
                        
                        if (_occluderIndex == -1)
                            ds_list_add(_targetOccludersList, id);
                    }
                }
            }
            
            __dsDebuggerListClear(_instancesList);
        }
    }
}

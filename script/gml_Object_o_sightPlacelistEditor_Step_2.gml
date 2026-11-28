if (mouse_check_button_pressed(mb_right))
{
    clipboardUpdate();
    
    if (sight == -4)
    {
        sight = scr_findNearestInstanceDepth(1783, mouse_x, mouse_y);
    }
    else
    {
        sight = -4;
        key = ds_map_find_first(global.sight_text);
    }
}

if (mouse_check_button_pressed(mb_left))
{
    if (sight != -4)
    {
        with (sight)
        {
            var _cellX = (mouse_x div 26) - grid_x;
            var _cellY = (mouse_y div 26) - grid_y;
            var _cellIndex = -1;
            var _placelistLength = array_length(placelist);
            
            for (var _i = 0; _i < _placelistLength; _i += 2)
            {
                if (placelist[_i] == _cellX && placelist[_i + 1] == _cellY)
                {
                    _cellIndex = _i;
                    break;
                }
            }
            
            if (_cellIndex == -1)
                array_push(placelist, _cellX, _cellY);
            else if (array_length(placelist) > 2)
                array_delete(placelist, _cellIndex, 2);
        }
        
        clipboardUpdate();
    }
}

if (sight != -4)
{
    if (keyboard_check_pressed(vk_left))
    {
        var _previousKey = ds_map_find_previous(global.sight_text, key);
        
        if (__is_undefined(_previousKey))
            key = ds_map_find_first(global.sight_text);
        else
            key = _previousKey;
        
        with (sight)
            text = ds_map_find_value(global.sight_text, other.key);
        
        clipboardUpdate();
    }
    
    if (keyboard_check_pressed(vk_right))
    {
        var _nextKey = ds_map_find_next(global.sight_text, key);
        
        if (__is_undefined(_nextKey))
            key = ds_map_find_last(global.sight_text);
        else
            key = _nextKey;
        
        with (sight)
            text = ds_map_find_value(global.sight_text, other.key);
        
        clipboardUpdate();
    }
}

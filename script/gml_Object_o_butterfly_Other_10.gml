event_inherited();

if (pickupID != -4)
{
    var _spriteIndex = sprite_index;
    
    with (pickupID)
    {
        var _arrayLength = array_length(butterfly_array);
        
        for (var _i = 0; _i < array_length(_arrayLength); _i++)
        {
            if (butterfly_array[_i] == _spriteIndex)
            {
                i_index = _i;
                break;
            }
        }
        
        image_index = i_index;
    }
}

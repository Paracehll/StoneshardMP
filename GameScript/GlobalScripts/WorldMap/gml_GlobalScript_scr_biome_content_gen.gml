function scr_biome_content_gen(arg0, arg1, arg2, arg3 = true, arg4 = -1)
{
    var _size = 9;
    
    if (arg2 > 1)
        _size = 14;
    
    var _count = 0;
    var _countMax = floor(((placelistSize / _size) * arg0) / 100);
    
    repeat (_countMax * 2)
    {
        var _place_index = (irandom(ds_list_size(placelist) - 1) div 2) * 2;
        var _instance_id = scr_forrest_gen_ext(arg1, 0, 0, ds_list_find_value(placelist, _place_index), ds_list_find_value(placelist, _place_index + 1), arg2);
        
        if (_instance_id != -4)
        {
            if (arg3)
            {
                ds_list_delete(placelist, _place_index);
                ds_list_delete(placelist, _place_index);
            }
            
            if (arg4 != -1)
                ds_list_add(arg4, _instance_id);
            
            _count++;
        }
        
        if (_count >= _countMax)
            break;
    }
}

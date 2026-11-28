function scr_biome_decal_gen(arg0, arg1, arg2, arg3 = true, arg4 = true)
{
    var _size = 9;
    
    if (arg2 > 1)
        _size = 14;
    
    var _count = 0;
    var _countMax = floor(((decallistSize / _size) * arg0) / 100);
    
    repeat (_countMax * 2)
    {
        var _place_index = (irandom(ds_list_size(decallist) - 1) div 2) * 2;
        var _instance_id = scr_forrest_gen_ext(arg1, 0, 0, ds_list_find_value(decallist, _place_index), ds_list_find_value(decallist, _place_index + 1), arg2, arg4);
        
        if (_instance_id != -4)
        {
            if (arg3)
            {
                ds_list_delete(decallist, _place_index);
                ds_list_delete(decallist, _place_index);
            }
            
            _count++;
        }
        
        if (_count >= _countMax)
            break;
    }
}

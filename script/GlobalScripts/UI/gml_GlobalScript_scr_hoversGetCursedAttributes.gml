function scr_hoversGetCursedAttributes()
{
    var _array = [];
    var _cursedList = ds_map_find_value(data, "Curse");
    
    if (!__is_undefined(_cursedList))
    {
        var _cursedListSize = ds_list_size(_cursedList);
        
        for (var _i = 2; _i < _cursedListSize; _i += 2)
            array_push(_array, ds_list_find_value(_cursedList, _i), string_to_real(ds_list_find_value(_cursedList, _i + 1)));
    }
    
    return _array;
}

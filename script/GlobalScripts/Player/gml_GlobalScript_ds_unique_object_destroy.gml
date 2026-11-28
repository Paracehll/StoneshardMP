function ds_unique_object_destroy(arg0, arg1)
{
    var _array = ds_map_find_value(global.uniqueElement, arg0);
    var _size = array_length(_array);
    
    for (var i = 0; i < _size; i++)
    {
        if (_array[i].Name == arg1)
        {
            array_delete(ds_map_find_value(global.uniqueElement, arg0), i, 1);
            break;
        }
    }
}

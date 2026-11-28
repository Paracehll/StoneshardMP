function scr_delete_buff_type(arg0)
{
    var _count = 0;
    var _array = scr_instance_in_list(arg0, buffs, 1);
    var _lenght = array_length(_array);
    
    for (var i = 0; i < _lenght; i++)
    {
        with (_array[i])
        {
            if (!object_is_ancestor(object_index, o_buff_stance) && !object_is_ancestor(object_index, o_buff_maneuver))
            {
                _count++;
                instance_destroy();
            }
        }
    }
    
    return _count;
}

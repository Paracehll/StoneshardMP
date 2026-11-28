function scr_destroy_aura()
{
    var _size = ds_list_size(aura);
    
    for (var i = 0; i < _size; i++)
    {
        with (ds_list_find_value(aura, i))
            instance_destroy();
    }
}

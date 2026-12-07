var _count = array_length(cleanup_preset_instances);

if (_count != 0)
{
    var i = _count - 1;
    
    while (i >= 0)
    {
        instance_destroy(cleanup_preset_instances[i]);
        i--;
    }
    
    instance_destroy();
}

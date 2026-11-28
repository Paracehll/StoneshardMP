with (target)
{
    var _buff = scr_instance_exists_in_list(6092);
    
    with (_buff)
        instance_destroy();
    
    _buff = scr_instance_exists_in_list(6093);
    
    with (_buff)
        instance_destroy();
}

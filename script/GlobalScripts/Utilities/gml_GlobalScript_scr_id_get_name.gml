function scr_id_get_name(arg0)
{
    var _name = "name[N/A]";
    
    with (arg0)
        _name = variable_instance_get_ext(id, "name", object_get_name(object_index));
    
    return _name;
}

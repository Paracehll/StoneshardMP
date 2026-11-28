function scr_id_get_name_color_tag(arg0)
{
    var _colorTag = "N/A";
    
    with (arg0)
        _colorTag = variable_instance_get_ext(id, "name_color_tag", "N/A");
    
    return _colorTag;
}

function scr_unit_wound_get_name(arg0, arg1)
{
    var _name = "N/A";
    
    with (arg0)
    {
        if (object_is(object_index, 3804) && Body_Parts_Exist)
        {
            var _bodypartData = variable_struct_get_ext(global.body_parts, arg1, -1);
            
            if (_bodypartData != -1)
            {
                var _textTag = variable_instance_get_ext(id, "wound_text_tag_" + arg1, "N/A");
                
                if (_textTag != "N/A")
                    _name = variable_struct_get_ext(_bodypartData, "name_" + _textTag, "N/A");
            }
        }
    }
    
    return _name;
}

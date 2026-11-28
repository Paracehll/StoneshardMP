function scr_unit_wound_get_sprite(arg0, arg1, arg2)
{
    var _spriteIndex = "N/A";
    
    with (arg0)
    {
        var _bodypartData = variable_struct_get_ext(global.body_parts, arg1, -1);
        
        if (_bodypartData != -1)
        {
            var _spriteTag = variable_instance_get_ext(id, "wound_sprite_tag_" + arg1, "N/A");
            
            if (_spriteTag != "N/A")
                _spriteIndex = variable_struct_get_ext(_bodypartData, "wound" + string(arg2) + "_sprite_" + _spriteTag, -1);
        }
    }
    
    return _spriteIndex;
}

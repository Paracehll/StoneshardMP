function scr_voice_text(arg0, arg1 = -4, arg2 = 16777215, arg3 = 0, arg4 = -39, arg5 = 0)
{
    var _unitText = -4;
    
    with (o_unit_text)
    {
        if (owner == other.id)
            instance_destroy();
    }
    
    if (instance_exists(o_player))
    {
        _unitText = instance_create_depth(x + arg3, y + arg4, 0, o_unit_text);
        
        with (_unitText)
        {
            visible = false;
            owner = other.id;
            isStatic = object_is_ancestor(owner.object_index, o_player);
            text = arg0;
            color = arg2;
            offsetX = arg3;
            offsetY = arg4;
            alarm[2] = arg5;
            event_user(15);
        }
        
        if (arg1 != -4)
            audio_play_sound(__asset_get_index(arg1), 1, 0);
    }
    
    return _unitText;
}

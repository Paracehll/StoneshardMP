function scr_globalmapMarkFind(arg0, arg1, arg2, arg3)
{
    var _mark = -4;
    
    with (o_globalmap)
    {
        with (marksContainer)
        {
            for (var _i = 0; _i < guiChildrenCount; _i++)
            {
                with (ds_list_find_value(guiChildrenList, _i))
                {
                    if (object_index == arg0 || object_is_ancestor(object_index, arg0))
                    {
                        if (sprite_index == arg1 && gridX == arg2 && gridY == arg3)
                            _mark = id;
                    }
                }
                
                if (_mark != -4)
                    break;
            }
        }
    }
    
    return _mark;
}

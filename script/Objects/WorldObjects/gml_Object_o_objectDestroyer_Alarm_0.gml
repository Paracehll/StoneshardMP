var destroyType = o_dungeon_controller.blackListObjects;
var _list = __dsDebuggerListCreate();
var _length = array_length(destroyType);

for (var f = 0; f < _length; f++)
{
    __dsDebuggerListClear(_list);
    var target = destroyType[f];
    var _num = collision_rectangle_list(x + 1, y + 1, (x + 26) - 1, (y + 26) - 1, target, false, true, _list, false);
    
    switch (target)
    {
        case 4063:
            for (var i = 0; i < _num; i++)
            {
                var _id = ds_list_find_value(_list, i).object_index;
                
                if (!scr_dungeonHasInWhiteList(_id))
                {
                    with (ds_list_find_value(_list, i))
                    {
                        if (object_get_name(ds_list_find_value(_list, i)) == "o_church_walldecor02")
                            __show_debug_message("");
                        
                        customDestroy();
                        instance_destroy(id, false);
                    }
                }
            }
            
            break;
        
        default:
            for (var i = 0; i < _num; i++)
            {
                with (ds_list_find_value(_list, i))
                    instance_destroy(id);
            }
            
            break;
    }
}

_list = __dsDebuggerListDestroy(_list);
instance_destroy();

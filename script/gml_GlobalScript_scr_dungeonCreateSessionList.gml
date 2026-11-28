function scr_dungeonCreateSessionList(arg0, arg1)
{
    if (!variable_global_exists("uniqueElement") || global.uniqueElement == -4 || __is_undefined(global.uniqueElement))
        global.uniqueElement = __dsDebuggerMapCreate();
    
    if (!variable_global_exists("uniqueElementArhive") || global.uniqueElementArhive == -4 || __is_undefined(global.uniqueElementArhive))
        global.uniqueElementArhive = __dsDebuggerMapCreate();
    
    var size = array_length(arg1);
    var targetArray = array_create(size);
    var targetArrayArhive = array_create(size);
    
    for (var i = 0; i < size; i++)
    {
        var _count = scr_dungeonGetRoomsCount(arg0, arg1[i].Name);
        targetArray[i] = [arg1[i], _count];
        targetArrayArhive[i] = [arg1[i], _count];
    }
    
    ds_map_set(global.uniqueElement, arg0, targetArray);
    ds_map_set(global.uniqueElementArhive, arg0, targetArrayArhive);
}

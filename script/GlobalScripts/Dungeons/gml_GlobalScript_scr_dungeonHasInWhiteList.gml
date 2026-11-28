function scr_dungeonHasInWhiteList(arg0)
{
    var _objsArray = o_dungeon_controller.whiteListObjects;
    var _size = array_length(_objsArray);
    
    for (var i = 0; i < _size; i++)
    {
        var _obj = _objsArray[i];
        
        if (object_is_ancestor(arg0, _obj) || arg0 == _obj)
            return true;
    }
    
    return false;
}

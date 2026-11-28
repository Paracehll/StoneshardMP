function scr_dungeonIsNodeVisited(arg0, arg1)
{
    var _size = ds_list_size(arg0);
    
    for (var i = 0; i < _size; i++)
    {
        var _visitedNode = ds_list_find_value(arg0, i);
        
        if (arg1 == _visitedNode)
            return true;
    }
    
    return false;
}

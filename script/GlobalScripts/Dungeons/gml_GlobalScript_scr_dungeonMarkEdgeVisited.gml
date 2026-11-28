function scr_dungeonMarkEdgeVisited(arg0, arg1)
{
    var _size = ds_list_size(visitedEdgeList);
    
    for (var i = 0; i < _size; i++)
    {
        var _visitedNodeArray = ds_list_find_value(visitedEdgeList, i);
        var _visitedNode = _visitedNodeArray[0];
        
        if (arg0 == _visitedNode)
        {
            var _dirArray = _visitedNodeArray[1];
            var _dirSize = array_length(_dirArray);
            
            for (var j = 0; j < _dirSize; j++)
            {
                var _dir = _dirArray[j];
                
                if (_dir == arg1)
                    exit;
            }
            
            array_push(_dirArray, arg1);
            exit;
        }
    }
    
    ds_list_add(visitedEdgeList, [arg0, [arg1]]);
}

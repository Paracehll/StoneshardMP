function scr_glmap_getNearesConnector(arg0, arg1, arg2, arg3)
{
    var firstFreeExits = scr_glmap_getFreeRoadConnector(arg0, arg1);
    var secondFreeExits = scr_glmap_getFreeRoadConnector(arg2, arg3);
    
    if (array_length(firstFreeExits) == 0)
        array_push(firstFreeExits, new Vector2(0, 0));
    
    if (array_length(secondFreeExits) == 0)
        array_push(secondFreeExits, new Vector2(0, 0));
    
    var nodeList = __dsDebuggerListCreate();
    
    function addNode(arg0, arg1, arg2, arg3, arg4)
    {
        var distance = scr_glmap_getDistance(arg1, arg3);
        ds_list_add(arg4, [[arg0, arg2], distance]);
    }
    
    for (var j = 0; j < array_length(firstFreeExits); j++)
    {
        for (var k = 0; k < array_length(secondFreeExits); k++)
        {
            var first = array_get(firstFreeExits, j);
            var second = array_get(secondFreeExits, k);
            addNode(j, new Vector2(arg0 + first.x, arg1 + first.y), k, new Vector2(arg2 + second.x, arg3 + second.y), nodeList);
        }
    }
    
    scr_nodeList_sort(nodeList, 0, ds_list_size(nodeList) - 1);
    var coord = ds_list_find_value(nodeList, 0);
    nodeList = __dsDebuggerListDestroy(nodeList);
    return [array_get(firstFreeExits, coord[0][0]), array_get(secondFreeExits, coord[0][1])];
}

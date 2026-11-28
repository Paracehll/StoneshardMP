function scr_glmap_getRandomConnector(arg0, arg1)
{
    var freeExits = scr_glmap_getFreeRoadConnector(arg0, arg1);
    
    if (array_length(freeExits) == 0)
        return undefined;
    
    var randomExit = array_get(freeExits, irandom(array_length(freeExits) - 1));
    return new Vector2(randomExit.x, randomExit.y);
}

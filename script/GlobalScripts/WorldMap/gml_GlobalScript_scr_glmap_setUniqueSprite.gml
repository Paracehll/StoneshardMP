function scr_glmap_setUniqueSprite(arg0)
{
    if (global.uniqueElement == -4)
        global.uniqueElement = __dsDebuggerMapCreate();
    
    if (global.uniqueElementArhive == -4)
        global.uniqueElementArhive = __dsDebuggerMapCreate();
    
    var indexNumber = sprite_get_number(arg0);
    var indexArray = array_create(indexNumber, 0);
    var indexArrayArhive = array_create(indexNumber, 0);
    
    for (var i = 0; i < indexNumber; i++)
    {
        indexArray[i] = i;
        indexArrayArhive[i] = i;
    }
    
    ds_map_set(global.uniqueElement, sprite_get_name(arg0), indexArray);
    ds_map_set(global.uniqueElementArhive, sprite_get_name(arg0), indexArrayArhive);
}

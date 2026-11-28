function scr_glmap_getUniqueSprite(arg0)
{
    var _array = ds_map_find_value(global.uniqueElement, sprite_get_name(arg0));
    var size = array_length(_array);
    
    if (size <= 0)
    {
        var arhiveElement = ds_map_find_value(global.uniqueElementArhive, sprite_get_name(arg0));
        var targetElement = ds_map_find_value(global.uniqueElement, sprite_get_name(arg0));
        array_copy(targetElement, 0, arhiveElement, 0, array_length(arhiveElement));
    }
    
    var rnd = array_length(_array) - 1;
    var rndIndex = irandom(rnd);
    var spriteIndex = _array[rndIndex];
    array_delete(_array, rndIndex, 1);
    return spriteIndex;
}

function scr_glmap_getUnicArrayElement(arg0, arg1)
{
    for (var i = 0; i < array_length(arg0); i++)
    {
        var arrayElement = arg0[i];
        
        if (arrayElement == arg1)
        {
            array_delete(arg0, i, 1);
            break;
        }
    }
    
    var size = array_length(arg0) - 1;
    return arg0[irandom(size)];
}

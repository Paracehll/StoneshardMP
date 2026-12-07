function scr_glmap_inBlackLIst(arg0, arg1)
{
    var size = ds_list_size(arg0);
    
    for (var i = 0; i < size; i++)
    {
        var element = ds_list_find_value(arg0, i);
        
        if (element.x == arg1.x && element.y == arg1.y)
            return true;
    }
    
    return false;
}

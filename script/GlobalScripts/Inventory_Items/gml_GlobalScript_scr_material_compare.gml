function scr_material_compare(arg0, arg1)
{
    if (!is_array(arg1))
    {
        if (arg1 == "all")
            return true;
    }
    else
    {
        var _size = array_length(arg1);
        
        for (var i = 0; i < _size; i++)
        {
            if (arg1[i] == arg0 || arg1[i] == "all")
                return true;
        }
    }
    
    return false;
}

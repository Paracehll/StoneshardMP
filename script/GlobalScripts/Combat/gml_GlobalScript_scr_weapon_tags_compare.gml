function scr_weapon_tags_compare(arg0, arg1)
{
    if (arg1 == "all")
        return true;
    
    if (arg1 == "")
        return true;
    
    var tags_wrapped = " " + arg1 + " ";
    var size = array_length(arg0);
    
    for (var i = 0; i < size; i++)
    {
        if (string_pos(" " + arg0[i] + " ", tags_wrapped) == 0)
            return false;
    }
    
    return true;
}

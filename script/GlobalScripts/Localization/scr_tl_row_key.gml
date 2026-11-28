function scr_tl_row_key(arg0)
{
    var row = arg0;
    
    if (!is_array(row))
        return "";
    
    return string(scr_tl_at(row, 0, "")) + "|" + string(scr_tl_at(row, 2, "")) + "|" + string(scr_tl_at(row, 18, 0)) + "|" + string(scr_tl_at(row, 19, 0));
}

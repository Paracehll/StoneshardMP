function scr_bs_pair_map(arg0)
{
    var src = arg0;
    var out = ds_map_create();
    
    if (!is_array(src))
        return out;
    
    var count = array_length(src);
    
    for (var i = 0; i < count; i++)
    {
        var line = src[i];
        
        if (!is_string(line))
            continue;
        
        var bar = string_pos("|", line);
        
        if (bar > 1)
        {
            var key = string_copy(line, 1, bar - 1);
            
            if (!ds_map_exists(out, key))
                ds_map_add(out, key, string_delete(line, 1, bar));
        }
    }
    
    return out;
}

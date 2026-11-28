function scr_bs_pic(arg0, arg1)
{
    var ent = scr_bs_at(bs_entries, arg0, -1);
    
    if (!is_array(ent))
        return [];
    
    var keys = scr_bs_at(ent, 4, []);
    var objs = scr_bs_at(ent, 8, []);
    var key = scr_bs_at(keys, arg1, "");
    
    if (!is_string(key) || key == "")
        return [];
    
    if (!scr_bs_is_map(bs_pics))
        bs_pics = ds_map_create();
    
    var cached = ds_map_find_value(bs_pics, key);
    
    if (is_array(cached))
        return cached;
    
    var pic = scr_bs_pic_of(scr_bs_at(objs, arg1, ""));
    
    if (array_length(pic) == 0)
    {
        var objCount = is_array(objs) ? array_length(objs) : 0;
        
        for (var f = 0; f < objCount; f++)
        {
            if (f == arg1)
                continue;
            
            pic = scr_bs_pic_of(scr_bs_at(objs, f, ""));
            
            if (array_length(pic) > 0)
                break;
        }
    }
    
    ds_map_set(bs_pics, key, pic);
    return pic;
}

function scr_bs_read(arg0)
{
    var fileName = arg0;
    
    if (!file_exists(fileName))
        return false;
    
    var fh = file_text_open_read(fileName);
    
    if (fh < 0)
        return false;
    
    var txt = "";
    
    while (!file_text_eof(fh))
    {
        txt += file_text_read_string(fh);
        file_text_readln(fh);
    }
    
    file_text_close(fh);
    
    if (txt == "")
        return false;
    
    var root = json_decode(txt);
    
    if (!scr_bs_is_map(root))
        return false;
    
    var ok = false;
    var killMap = ds_map_find_value(root, "kills");
    
    if (scr_bs_is_map(killMap))
    {
        ds_map_clear(bs_kills);
        var key = ds_map_find_first(killMap);
        var count = ds_map_size(killMap);
        
        for (var i = 0; i < count; i++)
        {
            if (is_string(key))
            {
                var val = ds_map_find_value(killMap, key);
                ds_map_set(bs_kills, key, is_numeric(val) ? max(0, floor(val)) : 0);
            }
            
            key = ds_map_find_next(killMap, key);
        }
        
        ok = true;
    }
    
    var skillMap = ds_map_find_value(root, "skills");
    
    if (ok && scr_bs_is_map(skillMap))
    {
        ds_map_clear(bs_skills);
        var skey = ds_map_find_first(skillMap);
        var scount = ds_map_size(skillMap);
        
        for (var j = 0; j < scount; j++)
        {
            var sval = ds_map_find_value(skillMap, skey);
            
            if (is_string(skey) && is_string(sval))
                ds_map_set(bs_skills, skey, sval);
            
            skey = ds_map_find_next(skillMap, skey);
        }
    }
    
    ds_map_destroy(root);
    return ok;
}

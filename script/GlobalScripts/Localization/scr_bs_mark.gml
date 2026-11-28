function scr_bs_mark(arg0, arg1, arg2, arg3)
{
    var key = arg0;
    var killed = arg1;
    var skillArr = arg2;
    var objName = arg3;
    
    if (!scr_bs_sync())
        return false;
    
    if (!scr_bs_is_map(bs_track))
        scr_bs_track_init();
    
    if (!scr_bs_is_map(bs_track))
        return false;
    
    if (!is_string(key) || !ds_map_exists(bs_track, key))
    {
        key = -1;
        
        if (is_string(objName) && scr_bs_is_map(bs_objkey))
        {
            var alt = ds_map_find_value(bs_objkey, objName);
            
            if (is_string(alt))
                key = alt;
        }
        
        if (!is_string(key))
            return false;
    }
    
    var changed = false;
    var cur = ds_map_find_value(bs_kills, key);
    
    if (is_undefined(cur) || !is_numeric(cur))
    {
        cur = 0;
        changed = true;
    }
    
    if (killed)
    {
        cur += 1;
        changed = true;
    }
    
    if (changed)
        ds_map_set(bs_kills, key, cur);
    
    if (is_array(skillArr))
    {
        var known = ds_map_find_value(bs_skills, key);
        
        if (!is_string(known))
            known = "";
        
        var before = known;
        var skillCount = array_length(skillArr);
        
        for (var i = 0; i < skillCount; i++)
        {
            var sk = skillArr[i];
            
            if (is_string(sk) && sk != "" && string_pos("," + sk + ",", "," + known + ",") == 0)
                known = (known == "") ? sk : (known + "," + sk);
        }
        
        if (known != before)
        {
            ds_map_set(bs_skills, key, known);
            changed = true;
        }
    }
    
    if (changed)
    {
        bs_dirty = true;
        bs_data_ver++;
        
        if (bs_save_timer <= 0)
            bs_save_timer = 600;
    }
    
    return changed;
}

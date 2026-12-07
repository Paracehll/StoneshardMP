function scr_bs_scan()
{
    if (!scr_bs_sync())
        return 0;
    
    if (!scr_bs_is_map(bs_track))
        scr_bs_track_init();
    
    if (!scr_bs_is_map(bs_track))
        return 0;
    
    var trackMap = bs_track;
    var killMap = bs_kills;
    var found = [];
    
    with (o_enemy)
    {
        if (visible && variable_instance_exists(id, "unitParamName"))
        {
            var key = unitParamName;
            
            if (is_string(key) && ds_map_exists(trackMap, key) && !ds_map_exists(killMap, key) && is_visible())
            {
                var skillArr = -1;
                
                if (variable_instance_exists(id, "skill_id_name"))
                    skillArr = skill_id_name;
                
                array_push(found, [key, skillArr]);
            }
        }
    }
    
    var foundCount = array_length(found);
    
    for (var i = 0; i < foundCount; i++)
    {
        var item = found[i];
        scr_bs_mark(scr_bs_at(item, 0, ""), false, scr_bs_at(item, 1, -1), "");
    }
    
    return foundCount;
}

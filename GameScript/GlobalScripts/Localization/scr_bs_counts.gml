function scr_bs_counts()
{
    var entCount = array_length(bs_entries);
    bs_e_unl = array_create(entCount, false);
    bs_e_kills = array_create(entCount, 0);
    bs_e_prior = array_create(entCount, false);
    bs_fam_unl = array_create(6, 0);
    bs_unlocked = 0;
    
    for (var i = 0; i < entCount; i++)
    {
        var keys = scr_bs_at(bs_entries[i], 4, []);
        var keyCount = array_length(keys);
        var unl = false;
        var kills = 0;
        var prior = false;
        
        for (var k = 0; k < keyCount; k++)
        {
            if (scr_bs_is_map(bs_prior) && ds_map_exists(bs_prior, keys[k]))
                prior = true;
            
            var val = ds_map_find_value(bs_kills, keys[k]);
            
            if (!is_undefined(val))
            {
                unl = true;
                
                if (is_numeric(val))
                    kills += val;
            }
        }
        
        bs_e_unl[i] = unl;
        bs_e_kills[i] = kills;
        bs_e_prior[i] = prior;
        
        if (unl)
        {
            bs_unlocked++;
            var fam = clamp(scr_bs_at(bs_entries[i], 1, 5), 0, 5);
            bs_fam_unl[fam] += 1;
            bs_fam_unl[0] += 1;
        }
    }
    
    bs_count_ver = bs_data_ver;
}

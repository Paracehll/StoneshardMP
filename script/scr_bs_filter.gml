function scr_bs_filter()
{
    var search = string_lower(string_trim(bs_search));
    var entCount = array_length(bs_entries);
    var items = [];
    var n = 0;
    var lastFam = -1;
    
    for (var i = 0; i < entCount; i++)
    {
        var ent = bs_entries[i];
        var fam = scr_bs_at(ent, 1, 5);
        
        if (bs_family != 0 && fam != bs_family)
            continue;
        
        if (search != "")
        {
            if (!scr_bs_at(bs_e_unl, i, false))
                continue;
            
            if (string_pos(search, scr_bs_at(ent, 7, "")) == 0)
                continue;
        }
        
        if (bs_family == 0 && fam != lastFam)
        {
            items[n] = -1 - fam;
            n++;
            lastFam = fam;
        }
        
        items[n] = i;
        n++;
    }
    
    bs_list = items;
}

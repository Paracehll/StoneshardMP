function scr_weapon_generation_prefix_search(arg0, arg1)
{
    for (var i = 0; i < arg0; i++)
    {
        var j = true;
        var count = 0;
        
        while (j)
        {
            count++;
            key = ds_map_find_first(arg1);
            
            repeat (random(ds_map_size(arg1)))
                key = ds_map_find_next(arg1, key);
            
            if (ds_map_find_value(data, "Metatype") == ds_map_find_value(slotmap, ds_map_find_value(arg1, key)) || ds_map_find_value(slotmap, ds_map_find_value(arg1, key)) == "all")
                j = false;
            
            if (count > 100)
                exit;
        }
        
        char = ds_map_find_value(effect, ds_map_find_value(arg1, key));
        var k_curse;
        
        if (quality == Curse)
            k_curse = 1.3;
        else
            k_curse = 1;
        
        var X = random_range(5, 10);
        
        if (!__is_undefined(char))
            char = ceil(char * k_curse);
        else
            char = ceil(X * k_curse);
        
        var stat_name = ds_map_find_value(arg1, key);
        var full_name;
        
        if (char >= 0)
            full_name = stat_name + " +" + string(char) + scr_atr_percent(stat_name);
        else
            full_name = stat_name + " " + string(char) + scr_atr_percent(stat_name);
        
        ds_map_add(data, "Char" + string(n), full_name);
        n++;
        var existValue = ds_map_find_value(data, stat_name);
        
        if (__is_undefined(existValue))
            ds_map_add(data, string(stat_name), char);
        else
            ds_map_replace(data, string(stat_name), real(char) + real(existValue));
        
        ds_map_delete(arg1, key);
        
        if (n == 1)
            ds_map_add(data, "key", key);
    }
}

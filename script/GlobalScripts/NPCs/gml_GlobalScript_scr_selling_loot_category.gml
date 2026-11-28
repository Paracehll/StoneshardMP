function scr_selling_loot_category()
{
    __dsDebuggerListClear(selling_loot_category);
    
    for (var i = 0; i < argument_count; i += 2)
    {
        var _category = argument[i];
        var _count = argument[i + 1];
        ds_list_add(selling_loot_category, _category, _count);
        
        if (!is_weapon_in_stock)
        {
            if (scr_is_weapon_slot(_category) || scr_is_armor_slot(_category))
                is_weapon_in_stock = true;
        }
    }
}

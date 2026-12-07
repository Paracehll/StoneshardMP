with (o_player)
{
    buffs_is_change = false;
    buff_end_turn = false;
}

if (object_index == o_inv_bottle)
{
    scr_potion_use();
}
else
{
    if (!object_is_ancestor(object_index, o_inv_map))
    {
        scr_characterStatsConsumUse();
        
        if (ds_list_find_index(category, "alcohol") >= 0)
        {
            scr_characterStatsUpdateAdd("usedAlco", 1);
            scr_characterStatsTypesUse("usedAlcoTypes", "usedAlcoTypes");
        }
        
        if (ds_list_find_index(category, "drug") >= 0)
        {
            scr_characterStatsUpdateAdd("usedDrugs", 1);
            scr_characterStatsTypesUse("usedDrugsTypes", "usedDrugsTypes");
        }
        
        if (!object_is_ancestor(object_index, o_inv_recipes))
            scr_actionsLog("useItem", [scr_actionsLogGetName(5376), log_text, scr_actionsLogGetName(id)]);
    }
    else
    {
        scr_actionsLog("readMap", [scr_actionsLogGetName(id), scr_actionsLogGetName(5376)]);
    }
    
    scr_consum_use();
}

sh_diss = 200;
scr_item_set_stollen();

if (delete_after_use)
{
    if (duration > 0)
    {
        var dur = ds_map_find_value(data, "Duration");
        var change = dur - duration_change;
        
        if (change > 0)
            ds_map_replace(data, "Duration", change);
        else
            scr_item_destroy();
    }
    else
    {
        if (!__is_undefined(charge))
        {
            charge--;
            ds_map_replace(data, "charge", charge);
            
            if (charge <= 0)
                scr_item_destroy();
        }
        else
        {
            scr_item_destroy();
        }
        
        if (ds_exists(data, ds_type_map))
        {
            if (have_pieces)
            {
                i_index = max_charge - charge;
                ds_map_replace(data, "i_index", i_index);
            }
        }
    }
}

scr_skill_call_buff(2871, 5376);
scr_allturn();

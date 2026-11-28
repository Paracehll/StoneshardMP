function scr_caravanFollowerPerksInit(arg0)
{
    var _perk_list = __dsDebuggerListCreate();
    var _perk_data_1 = __dsDebuggerMapCreate();
    var _perk_data_2 = __dsDebuggerMapCreate();
    var _perk_data_3 = __dsDebuggerMapCreate();
    var _perk_data_4 = __dsDebuggerMapCreate();
    
    switch (arg0)
    {
        case "o_npc_darrel_caravan":
            ds_map_set(_perk_data_1, "perk_id", "Forced_March");
            ds_map_set(_perk_data_1, "is_activated", false);
            ds_map_set(_perk_data_2, "perk_id", "Familiar_Roads");
            ds_map_set(_perk_data_2, "is_activated", true);
            ds_map_set(_perk_data_3, "perk_id", "Safe_Routes");
            ds_map_set(_perk_data_3, "is_activated", true);
            ds_map_set(_perk_data_4, "perk_id", "Ingenuity");
            ds_map_set(_perk_data_4, "is_activated", false);
            break;
        
        case "o_npc_leif_caravan":
            ds_map_set(_perk_data_4, "perk_id", "Foray");
            ds_map_set(_perk_data_4, "trade_boosts_until", -4);
            ds_map_set(_perk_data_4, "is_activated", false);
            ds_map_set(_perk_data_3, "perk_id", "Extra_Supplies");
            ds_map_set(_perk_data_3, "is_activated", true);
            ds_map_set(_perk_data_2, "perk_id", "Proper_Logistics");
            ds_map_set(_perk_data_2, "is_activated", true);
            ds_map_set(_perk_data_1, "perk_id", "Personal_Training");
            ds_map_set(_perk_data_1, "is_activated", false);
            break;
        
        case "o_npc_alda_caravan":
            ds_map_set(_perk_data_1, "perk_id", "Reconnaisance");
            ds_map_set(_perk_data_1, "is_activated", false);
            ds_map_set(_perk_data_2, "perk_id", "Terrain_Knowledge");
            ds_map_set(_perk_data_2, "is_activated", true);
            ds_map_set(_perk_data_3, "perk_id", "Hunting_Secrets");
            ds_map_set(_perk_data_3, "is_activated", true);
            ds_map_set(_perk_data_4, "perk_id", "Gamekeepers_Brew");
            ds_map_set(_perk_data_4, "is_activated", false);
            break;
    }
    
    ds_list_add(_perk_list, _perk_data_1, _perk_data_2, _perk_data_3, _perk_data_4);
    var _size = ds_list_size(_perk_list);
    
    for (var i = 0; i < _size; i++)
        ds_list_mark_as_map(_perk_list, i);
    
    return _perk_list;
}

function scr_caravanFollowerAdd(arg0 = "o_npc_darrel_caravan", arg1 = 385, arg2 = -4)
{
    var _data = __dsDebuggerMapCreate();
    ds_map_set(_data, "npc_key", arg0);
    ds_map_set(_data, "added_at", scr_timeGetTimestamp());
    
    if (!instance_exists(arg1))
        arg1 = 3766;
    
    var _perk_list = scr_caravanFollowerPerksInit(arg0);
    ds_map_add_list(_data, "perk_list", _perk_list);
    ds_list_add(global.caravanFollowersList, _data);
    ds_list_mark_as_map(global.caravanFollowersList, ds_list_size(global.caravanFollowersList) - 1);
    
    with (arg1)
    {
        ds_map_set(_data, "name_index", name_index);
        ds_map_set(_data, "occupation_key", occupation);
        ds_map_set(_data, "avatar_name", sprite_get_name(avatar));
        ds_map_set(_data, "loyalty", scr_npc_get_global_info("loyalty"));
        target_array = target_array_switch;
        scr_npc_set_global_info("packing_up", true);
        ds_map_set(_data, "caravan_spending_time", scr_npc_get_global_info("caravan_spending_time"));
    }
    
    if (arg0 == "o_npc_alda_caravan")
    {
        if (arg2 >= 25)
            scr_playerPerkCreate(62);
        
        if (scr_quest_get_complete("questManticore") || scr_quest_get_progress("questManticore", "questManticore_BringCradle") != -1)
            scr_caravanEventRemoveSceneFromEventList("alda_manticore");
        
        scr_steam_achivment("The_Hunt_Begins");
    }
    else if (arg0 == "o_npc_darrel_caravan")
    {
        scr_steam_achivment("Old_Friend");
        scr_atr_set("darrel_location", "r_DocksTavern01floor");
    }
    else if (arg0 == "o_npc_leif_caravan")
    {
        scr_steam_achivment("Farewell_to_Arms");
    }
    
    scr_characterStatsUpdateAdd("hiredFollowers", 1);
    
    if (scr_caravanFollowerNumber() == 3)
        scr_steam_achivment("Full_House");
    
    if (arg2 != -4)
        ds_map_set(_data, "loyalty", arg2);
    
    scr_close_dialog();
}

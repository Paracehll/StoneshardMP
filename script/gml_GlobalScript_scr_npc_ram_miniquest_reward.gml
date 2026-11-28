function scr_npc_ram_miniquest_reward(arg0 = false)
{
    if (arg0)
        return scr_instance_exists_item(5217);
    
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
    {
        with (scr_inventory_add_weapon(choose("Fang Pendant"), UnknownEnum.Value_2))
            ds_map_replace(data, "Duration", ds_map_find_value(data, "MaxDuration"));
    }
    
    scr_delete_item(5217);
    var _reputation = scr_globaltile_reputation_calc(25);
    scr_globaltile_reputation_update(_reputation, global.osbrook_x, global.osbrook_y);
    scr_globaltile_reputation_log(scr_settlementReputationLogCreate("comission", _reputation, "N/A", "fetchRam"), global.osbrook_x, global.osbrook_y);
    scr_achievement_FetchThis_complete("fetchRam");
}

enum UnknownEnum
{
    Value_2 = 2
}

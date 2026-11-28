function scr_contract_take(arg0, arg1 = -4, arg2 = -4, arg3 = false)
{
    if (arg1 == -4)
    {
        arg1 = village_xy[0];
        arg2 = village_xy[1];
    }
    
    var _contract_map;
    
    if (!arg3)
        _contract_map = scr_contract_get_map(arg0);
    else
        _contract_map = arg0;
    
    ds_map_replace(_contract_map, "isTaken", true);
    ds_map_replace(_contract_map, "Contract_Progress", 0);
    var _contract_dealine = ds_map_find_value(_contract_map, "Contract_Deadline");
    
    if (_contract_dealine > 24)
    {
        if (scr_caravanUpgradeIsOpen("Network"))
            ds_map_replace(_contract_map, "Contract_Deadline", _contract_dealine + 24);
    }
    
    scr_journalTaskAdd(ds_map_find_value(global.journalDataMap, "contractsList"), scr_contract_get_index(_contract_map));
    scr_journalDiaryUpdate(_contract_map, false, true);
    var _contract_id = ds_map_find_value(_contract_map, "contract_id");
    
    if (_contract_id == "crypt_UnholyAltar")
    {
        with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
            scr_inventory_add_item(5142);
    }
    else if (_contract_id == "catacombs_DeadBodies")
    {
        with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        {
            repeat (3)
                scr_inventory_add_item(5084);
            
            scr_inventory_add_item(1711);
        }
    }
    
    if (ds_map_find_value(_contract_map, "Prepaid"))
    {
        var _reward_container = -4;
        
        with (o_reward_container)
        {
            _reward_container = id;
            break;
        }
        
        scr_reward_ext(ds_map_find_value(_contract_map, "Prepaid"), true, _reward_container);
    }
    
    scr_npc_lines_generic_hostage_reset_lines();
}

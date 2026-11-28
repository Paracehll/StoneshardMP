function scr_osbrook_segeant_welcome_reward(arg0)
{
    if (arg0 == "sergeant_pc_decline")
    {
        var _reputation = scr_globaltile_reputation_calc(50);
        scr_globaltile_reputation_update(_reputation, global.osbrook_x, global.osbrook_y);
        scr_globaltile_reputation_log(scr_settlementReputationLogCreate("dialogue", _reputation), global.osbrook_x, global.osbrook_y);
        exit;
    }
    
    print("Reward chosen:", arg0);
    var _reward = "";
    var _add_reward = -4;
    var _quality = UnknownEnum.Value_1;
    
    switch (arg0)
    {
        case "sergeant_welcome_sword":
            _reward = "Homemade Blade";
            break;
        
        case "sergeant_welcome_axe":
            _reward = "Peasant Hatchet";
            break;
        
        case "sergeant_welcome_mace":
            _reward = "Cudgel";
            break;
        
        case "sergeant_welcome_dagger":
            _reward = "Commoner Dagger";
            break;
        
        case "sergeant_welcome_shield":
            _reward = "Board Shield";
            break;
        
        case "sergeant_welcome_spear":
            _reward = "Peasant Spear";
            break;
        
        case "sergeant_welcome_gsword":
            _reward = "War Scythe";
            break;
        
        case "sergeant_welcome_gmace":
            _reward = "Big Club";
            break;
        
        case "sergeant_welcome_gaxe":
            _reward = "Lumberjack Longaxe";
            break;
        
        case "sergeant_welcome_staff":
            _reward = "Travelling Staff";
            break;
        
        case "sergeant_welcome_bow":
            _reward = "Peasant Bow";
            _add_reward = 5277;
            break;
        
        case "sergeant_welcome_cbow":
            _reward = "Training Crossbow";
            _add_reward = 5282;
            break;
        
        case "sergeant_welcome_sling":
            _reward = "Makeshift Sling";
            _add_reward = 3451;
            break;
    }
    
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
    {
        with (scr_inventory_add_weapon(_reward, _quality))
            scr_inv_atr_set("Duration", 100);
        
        if (_add_reward != -4)
            scr_inventory_add_item(_add_reward, id);
    }
}

enum UnknownEnum
{
    Value_1 = 1
}

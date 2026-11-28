function scr_questBreweryOdarReward01()
{
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
    {
        with (scr_inventory_add_item(4774))
            scr_container_add_gold(300);
        
        scr_inventory_add_item(5217);
        scr_inventory_add_weapon("Silver Ring");
    }
    
    with (o_npc_miller_osbrook)
        scr_npc_set_global_info("bonus_selling_price", -0.1);
    
    scr_quest_set_progress("GatheringCaravan", "GatheringCaravan_Quest", 1);
    scr_quest_set_progress("GatheringCaravan", "GatheringCaravan_FindVerren", 0);
    scr_quest_set_progress("Brewery", "BreweryReward", 1);
    scr_quest_set_complete("Brewery");
    var _brewery = scr_glmap_getLocation("OsbrookBrewery");
    var _brewery_x = _brewery.x;
    var _brewery_y = _brewery.y;
    scr_globaltile_reset(_brewery_x, _brewery_y, 244);
    scr_globaltile_set("room_type", room_get_name(r_OakenBreweryOsbrook), _brewery_x, _brewery_y);
    scr_globaltile_set("Fraction", "GrandMagistrate", _brewery_x, _brewery_y);
    scr_globaltile_set("Owner", "Osbrook", _brewery_x, _brewery_y);
    scr_globaltile_set("VerrenCart", true, global.osbrook_x, global.osbrook_y);
    scr_globaltile_set("DescriptionKey", "OsbrookBreweryEnd1", _brewery_x, _brewery_y);
    scr_globaltile_set("has_crime", true, _brewery_x, _brewery_y);
    scr_globaltile_set("jail", "r_villagehalljail", _brewery_x, _brewery_y);
    var _reputation = scr_globaltile_reputation_calc(500);
    scr_globaltile_reputation_update(_reputation, global.osbrook_x, global.osbrook_y);
    scr_globaltile_reputation_log(scr_settlementReputationLogCreate("quest", _reputation, "N/A", "Brewery"), global.osbrook_x, global.osbrook_y);
    scr_dialogue_perform_autosave();
}

function scr_questBreweryOdarReward02()
{
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        scr_inventory_add_item(4776, id, 500);
    
    var _reputation = scr_globaltile_reputation_calc(-400);
    scr_globaltile_reputation_update(_reputation, global.osbrook_x, global.osbrook_y);
    scr_globaltile_reputation_log(scr_settlementReputationLogCreate("quest", _reputation, "N/A", "Brewery"), global.osbrook_x, global.osbrook_y);
    
    if (scr_quest_get_progress("BanditFarm", "BanditFarmReward") == 1)
    {
        scr_quest_set_progress("Brewery", "BreweryClear", -1);
        scr_quest_set_progress("Brewery", "BreweryTellVerren", 0);
    }
}

function scr_questBreweryOdarReward03()
{
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
    {
        with (scr_inventory_add_item(4774))
            scr_container_add_gold(1000);
    }
    
    scr_quest_set_progress("GatheringCaravan", "GatheringCaravan_Quest", 1);
    scr_quest_set_progress("GatheringCaravan", "GatheringCaravan_FindVerren", 0);
    scr_quest_set_progress("Brewery", "BreweryReward", 1);
    scr_quest_set_complete("Brewery");
    var _brewery = scr_glmap_getLocation("OsbrookBrewery");
    var _brewery_x = _brewery.x;
    var _brewery_y = _brewery.y;
    scr_globaltile_reset(_brewery_x, _brewery_y, 244, "OsbrookBreweryEnd1", false);
    scr_globaltile_set("Owner", "Osbrook", _brewery_x, _brewery_y);
    scr_globaltile_set("Fraction", "GrandMagistrate", _brewery_x, _brewery_y);
    scr_globaltile_set("room_type", room_get_name(r_OakenBreweryOsbrook), _brewery_x, _brewery_y);
    scr_globaltile_set("VerrenCart", true, global.osbrook_x, global.osbrook_y);
    scr_globaltile_set("DescriptionKey", "OsbrookBreweryEnd1", _brewery_x, _brewery_y);
    scr_globaltile_set("has_crime", true, _brewery_x, _brewery_y);
    scr_globaltile_set("jail", "r_villagehalljail", _brewery_x, _brewery_y);
    scr_dialogue_perform_autosave();
}

function scr_questBreweryOdarReward04()
{
    var _reputation = scr_globaltile_reputation_calc(-600);
    scr_globaltile_reputation_update(_reputation, global.osbrook_x, global.osbrook_y);
    scr_globaltile_reputation_log(scr_settlementReputationLogCreate("quest", _reputation, "N/A", "Brewery"), global.osbrook_x, global.osbrook_y);
    
    if (scr_quest_get_progress("BanditFarm", "BanditFarmReward") == 1)
    {
        scr_quest_set_progress("Brewery", "BreweryClear", -1);
        scr_quest_set_progress("Brewery", "BreweryTellVerren", 0);
    }
    
    return false;
}

function scr_questBreweryOdarLies04c_reward()
{
    var _reputation = scr_globaltile_reputation_calc(-600);
    scr_globaltile_reputation_update(_reputation, global.osbrook_x, global.osbrook_y);
    scr_globaltile_reputation_log(scr_settlementReputationLogCreate("quest", _reputation, "N/A", "Brewery"), global.osbrook_x, global.osbrook_y);
}

function scr_questBreweryKrommReward01()
{
    with (o_npc_kromm)
        scr_npc_set_global_info("bonus_selling_price", -0.1);
}

function scr_questBreweryKrommReward02()
{
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
    {
        with (scr_inventory_add_item(4774))
            scr_container_add_gold(150);
    }
    
    with (o_npc_kromm)
    {
        scr_npc_set_global_info("bonus_selling_price", -0.15);
        scr_npc_set_global_info("bonus_buying_price", 0.05);
    }
}

function scr_brew_check_info()
{
    if (scr_dialogue_complete("questBreweryCarpDwarInf00"))
        return true;
    
    return false;
}

function scr_questBreweryNpcAtack()
{
    scr_dialogue_brewery_discard_brewer_route();
    
    with (o_brewery_npc)
        scr_npc_transition_to_enemy();
    
    scr_close_dialog();
}

function scr_brew_BanditFarmReward_complete()
{
    if (scr_quest_get_progress("BanditFarm", "BanditFarmClear") == 1)
        return true;
    
    return false;
}

function scr_brew_BanditFarmReward_uncomplete()
{
    if (scr_quest_get_progress("BanditFarm", "BanditFarmClear") != 1)
        return true;
    
    return false;
}

function scr_brew_questBreweryOdarLies()
{
    if (scr_dialogue_complete("questBreweryOdarLies05") && !scr_dialogue_complete("questBreweryKrommSafe00"))
        return true;
    
    return false;
}

function scr_brew_questBreweryKromm01()
{
    scr_dialogue_complete("questBreweryKromm01", true);
}

function scr_brew_questBreweryKrommSafe00()
{
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        scr_inventory_add_item(5062);
    
    var _brewery = scr_glmap_getLocation("OsbrookBrewery");
    var _brewery_x = _brewery.x;
    var _brewery_y = _brewery.y;
    var _reputation = scr_globaltile_reputation_get(_brewery_x, _brewery_y);
    
    if (_reputation < 5000)
    {
        var _extra = 5000 - _reputation;
        scr_globaltile_reputation_update(_extra, _brewery_x, _brewery_y, 0, 6000, true);
    }
    
    scr_dialogue_complete("questBreweryKrommSafe00", true);
}

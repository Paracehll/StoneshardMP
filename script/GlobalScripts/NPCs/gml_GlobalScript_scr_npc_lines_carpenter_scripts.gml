function scr_carpAssault()
{
    var _faction = "GrandMagistrate";
    scr_globalFractionSetCrime(_faction, scr_globalFraction(_faction, "Crime Status") + 4, -750, 1000, "assault");
    
    with (o_npc_carpenter_osbrook)
    {
        scr_npc_transition_to_enemy();
        scr_stateAttackAbs(true);
    }
    
    scr_dialogue_complete("questBreweryCarpDwarAgg02pc", true);
}

function scr_carpGetPlaneQuest()
{
    scr_dialogue_complete("questBreweryCarpDwarHelp00pc", true);
    scr_quest_set_progress("LostPlane", "LostCartFind", 0);
}

function scr_carpPlaneReward()
{
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
    {
        scr_inventory_add_item(5209);
        scr_inventory_add_item(4776, id, 25);
    }
    
    scr_quest_set_progress("LostPlane", "PlaneReturn", 1);
    scr_quest_set_complete("LostPlane");
}

function scr_carpPlaneRewardAfterQuest()
{
    var _ctx = instance_is(self, 9661) ? owner : id;
    
    with (_ctx)
    {
        scr_npc_set_global_info("bonus_stock_size", 0.1);
        scr_npc_set_global_info("bonus_buying_price", 0.05);
        scr_npc_set_global_info("bonus_selling_price", -0.05);
        scr_npc_set_global_info("bonus_repair_price", -0.1);
    }
}

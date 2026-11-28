function scr_npc_osbrook_innkeeper_day_reward()
{
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        scr_inventory_add_item(5210, id);
    
    scr_globaltile_set("tavernRewardTimestamp", scr_timeGetTimestamp());
}

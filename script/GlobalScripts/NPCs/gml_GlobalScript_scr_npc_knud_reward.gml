function scr_npc_knud_reward(arg0 = 100)
{
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
    {
        with (scr_inventory_add_item(4774, id))
            scr_container_add_gold(arg0);
    }
    
    scr_steam_achivment("A_Matter_of_Principle");
}

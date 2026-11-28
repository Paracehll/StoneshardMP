function scr_npc_emissar_reward_note()
{
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        scr_inventory_add_item(4811, id);
    
    scr_quest_set_progress("EmissarLetter", "EmissarLetter_Find", 0);
}

function scr_npc_mann_healer_reward()
{
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        scr_inventory_add_item(5210, id);
    
    scr_dialogue_complete("josh_drunk01", true);
    scr_close_dialog();
}

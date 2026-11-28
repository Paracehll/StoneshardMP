function scr_npc_elder_brynn_give_leaflet()
{
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        scr_inventory_add_item(3102);
}

function scr_npc_guards_brynn_give_leaflet()
{
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        scr_inventory_add_item(1951);
    
    scr_close_dialog();
}

function scr_npc_elder_brynn_give_letter()
{
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        scr_inventory_add_item(2570, id);
    
    scr_dialogue_complete("letterQuartermaster02b", 1);
}

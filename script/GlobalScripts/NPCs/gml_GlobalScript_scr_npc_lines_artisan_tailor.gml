function scr_npc_lines_artisan_tailor_check_letter()
{
    if (scr_instance_exists_item(3188) && !scr_dialogue_complete("artisan_tailor03_note"))
        return true;
    
    return false;
}

function scr_npc_lines_artisan_get_reward1()
{
    scr_dialogue_remove_item(3188);
    scr_dialogue_complete("artisan_tailor03_note", true);
    scr_close_dialog();
    
    with (o_npc_artisan_tailor03gq)
        Repair_Prices_Base -= 0.15;
}

function scr_npc_lines_artisan_get_reward2()
{
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        scr_inventory_add_item(4776, id, 100);
    
    scr_dialogue_remove_item(3188);
    scr_dialogue_complete("artisan_tailor03_note", true);
    scr_close_dialog();
    
    with (o_npc_artisan_tailor03gq)
        Repair_Prices_Base -= 0.15;
}

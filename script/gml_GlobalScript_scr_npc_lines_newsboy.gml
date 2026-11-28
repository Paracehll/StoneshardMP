function scr_npc_lines_newsboy_check_gold()
{
    if (o_player.gold >= 5)
        return true;
}

function scr_npc_lines_newsboy_give_leaflet()
{
    scr_gold_write_off(5, -4);
    scr_characterGoldSpend("spentDialogues", 5);
    
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        scr_inventory_add_item(1272);
    
    scr_close_dialog();
}

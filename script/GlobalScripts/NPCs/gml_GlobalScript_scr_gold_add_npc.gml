function scr_gold_add_npc(arg0)
{
    with (o_trade_inventory)
        owner.gold += arg0;
    
    with (o_inv_moneybag_trade)
        scr_container_add_gold(arg0);
    
    scr_gold_write_off(arg0, o_trade_inventory.id, true);
    
    with (o_trade_inventory)
        event_user(1);
}

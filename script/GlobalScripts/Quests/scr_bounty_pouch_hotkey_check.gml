function scr_bounty_pouch_hotkey_check()
{
    if (!instance_exists(o_player))
        exit;
    
    if (!keyboard_check_pressed(vk_f8))
        exit;
    
    if (!global.bounty_pouch_purchase_enabled)
        exit;
    
    if (!instance_exists(o_inventory))
        exit;
    
    if (instance_exists(o_trade_inventory))
        exit;
    
    if (!keyboard_check(ord("8")))
        exit;
    
    scr_gold_count(true);
    
    if (o_player.all_money < 8888)
    {
        if (global.language == 3)
            scr_actionsLogAddMessage("~r~金币不足~/~：购买赏金钱袋需要 ~y~8888~/~ 金币");
        else
            scr_actionsLogAddMessage("~r~Not enough crowns~/~: Bounty Pouch costs ~y~8888~/~");
        
        exit;
    }
    
    scr_gold_write_off(8888, undefined, true);
    scr_gold_count();
    scr_inventory_add_item(asset_get_index("o_inv_bounty_moneybag"), o_inventory.id);
    audio_play_sound(snd_skill_craft, 6, 0);
    
    if (global.language == 3)
        scr_actionsLogAddMessage("花费 ~y~8888~/~ 金币购入一只 ~y~赏金钱袋~/~");
    else
        scr_actionsLogAddMessage("Spent ~y~8888~/~ crowns on a ~y~Bounty Pouch~/~");
}

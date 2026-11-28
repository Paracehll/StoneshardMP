function scr_loot_brynn_bank_vault()
{
    scr_inventory_add_item(choose(5064, 5059, 998));
    scr_inventory_add_item(choose(5128, 5126, 5124));
    scr_inventory_add_item(4776, id, 15 + irandom(75));
    
    with (scr_inventory_add_item(9683))
        scr_container_add_gold(500 + irandom(500));
}

function scr_gold_add()
{
    var money = argument[0];
    var gold_exist = false;
    
    with (o_inv_gold)
    {
        if (stack < 50)
        {
            stack += money;
            gold_exist = true;
            break;
        }
    }
    
    if (!gold_exist)
        scr_inventory_add_item(4776, o_inventory.id, money);
}

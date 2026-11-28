function scr_npc_merchant_reward()
{
    var reward = choose(4776, "Brass Ring", "Brass Signet");
    
    with (o_reward_container)
    {
        if (reward != 4776)
            scr_inventory_add_weapon(reward, UnknownEnum.Value_1);
        else
            scr_inventory_add_item(4776, id, irandom_range(50, 100));
    }
}

enum UnknownEnum
{
    Value_1 = 1
}

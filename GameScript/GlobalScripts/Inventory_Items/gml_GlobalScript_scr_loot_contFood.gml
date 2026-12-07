function scr_loot_contFood()
{
    repeat (1 + scr_chance_value(100) + scr_chance_value(100, 1) + scr_chance_value(50, 1) + scr_chance_value(25, 1))
    {
        if (scr_chance_value(50, 1))
            scr_inventory_add_item(choose(4993, 4999, 5004, 4995, 4997, 5219, 5006, 5008, 5013));
        else if (scr_chance_value(33, 1))
            scr_inventory_add_item(choose(5210, 5218, 5213, 5209, 5207));
        else if (scr_chance_value(15, 1))
            scr_inventory_add_item(choose(4936, 3119, 4924, 4911, 4907, 4914, 4919, 4927, 4932));
        else if (scr_chance_value(75, 1))
            scr_inventory_add_item(choose(4942, 4960, 4945, 4962, 4966, 4948, 4952, 4959, 4955, 4979, 4982, 4984, 4988, 4990, 5025, 5028, 5031, 5201));
    }
}

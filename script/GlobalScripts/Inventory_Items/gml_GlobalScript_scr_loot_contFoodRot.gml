function scr_loot_contFoodRot()
{
    repeat (1 + scr_chance_value(100) + scr_chance_value(100, 1) + scr_chance_value(50, 1) + scr_chance_value(25, 1))
    {
        if (scr_chance_value(50, 1))
            scr_inventory_add_item(choose(4994, 5000, 5005, 4996, 4998, 8501, 5007, 5009, 5016));
        else if (scr_chance_value(33, 1))
            scr_inventory_add_item(choose(5210, 5218, 5213, 5209));
        else if (scr_chance_value(15, 1))
            scr_inventory_add_item(choose(4926, 4913, 4908, 4918, 4922, 4931, 4933));
        else if (scr_chance_value(75, 1))
            scr_inventory_add_item(choose(4944, 4961, 4946, 4963, 4967, 4951, 4953, 4958, 4957, 4980, 4983, 4986, 4989, 4992, 5026, 5029, 5033, 2754));
    }
}

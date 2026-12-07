event_inherited();
scr_selling_loot_object(1403, 1, 2038, choose(2, 4), choose(1107, 4491, 5612), choose(0, 1), choose(5228, 5226, 6959), 1, choose(5228, 5226, 6959), choose(0, 2), 5207, 1, choose(5186, 5182, 5178), 1, choose(5186, 5182, 5178), 1, choose(5104, 1773, 1936, 5106, 5105, 5111, 5102), choose(0, 1), choose(5094, 5080, 5085, 5091), choose(0, 1), choose(4906, 4915, 4925, 4920, 3337, 9301, 5054), choose(0, 2), choose(4906, 4915, 4925, 4920, 3337, 9301, 5054), choose(0, 3), choose(5282, 5284, 5283), choose(0, 1), choose(5370, 8009), choose(0, 1), choose(5277, 5279, 5278), choose(0, 1), 1238, 1, 5256, 1);

if (scr_caravanFollowerLoyaltyGet(object_get_name(object_index)) >= 75)
    scr_selling_loot_singular_stock(2837);

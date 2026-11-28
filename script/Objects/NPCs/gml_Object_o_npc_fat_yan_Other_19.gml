event_inherited();
scr_selling_loot_object(choose(2916, 599, 5871), 1, choose(263, 1342, 955), 1, choose(1384, 2807, 7106), 1, choose(988, 444, 181), 1, choose(3315, 2001, 20), 1, choose(4970, 4968, 4969, 4974, 4973), irandom_range(2, 4), 5219, irandom_range(1, 2), "vegetable", irandom_range(3, 6), "fruit", irandom_range(3, 6), 1667, irandom_range(4, 6), 4935, irandom_range(2, 3), choose(7667, 1912), irandom_range(1, 2), 4915, irandom_range(1, 2), 4920, irandom_range(2, 4), 4928, irandom_range(2, 4), 3454, irandom_range(2, 4), 1107, irandom_range(2, 4), 2038, irandom_range(4, 6), choose(6467, 4491, 5612), irandom_range(0, 1));
scr_selling_loot_singular_stock(5983, 8598, 3296);

if (scr_globaltile_reputation_perk_exists("specialtyGoods", village_xy[0], village_xy[1]))
    scr_selling_loot_singular_stock(2200);

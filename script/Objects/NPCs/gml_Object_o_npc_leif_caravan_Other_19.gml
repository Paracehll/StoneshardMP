event_inherited();
scr_selling_loot_object(choose(5232, 2199, 9040, 8571, 5238, 5231, 5236, 5228, 5234), choose(0, 1), 5207, 1, choose(5186, 5178), choose(1, 2), choose(5182, 5184), choose(1, 2), choose(5190, 5187, 5188, 5191, 5179, 5181, 5196), choose(0, 1), choose(5190, 5188, 5191, 5179, 5181, 5196), choose(0, 1), choose(5198, 5199, 5185, 5200, 5203, 5197, 5177), choose(0, 1), choose(5282, 5284, 5283), choose(2, 3), choose(5277, 5279, 5278), choose(2, 3), choose(5370, 8009), choose(2, 4), choose(4993, 3119, 4936, 3288, 272, 2184, 523, 1701, 1667), choose(0, 2), 5258, 1, 5256, 1, 1711, 1, 3661, irandom_range(1, 3));
scr_selling_loot_category("alcohol", choose(2, 3), "medicine", choose(2, 4));

if (scr_caravanFollowerLoyaltyGet(object_get_name(object_index)) >= 75)
    scr_selling_loot_singular_stock(300);

scr_caravanFollowerEventLeifGiftTradeCheck(true, false);

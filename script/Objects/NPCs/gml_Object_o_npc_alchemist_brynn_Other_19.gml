event_inherited();
var _tierKey = scr_globaltile_reputation_get_tier();

if (_tierKey == "amity")
    Equipment_Tier_Min = 3;

_tierKey = scr_globaltile_reputation_get_tier();

if (_tierKey == "respect")
    Equipment_Tier_Min = 4;

scr_selling_loot_category("Head", irandom_range(4, 6), "Chest", irandom_range(3, 5), "Arms", irandom_range(3, 4), "Waist", irandom_range(2, 3), "Legs", irandom_range(1, 2), "Back", irandom_range(1, 2), "2hStaff", irandom_range(4, 6), "alchemy", irandom_range(2, 4), "herb", irandom_range(0, 2));
scr_selling_loot_object(5224, irandom_range(1, 3), 5222, irandom_range(2, 3), 5225, irandom_range(1, 2), 5177, irandom_range(4, 6), 5187, irandom_range(1, 3), 9040, irandom_range(0, 2), 5228, irandom_range(1, 2), 5084, irandom_range(3, 5), 5200, irandom_range(1, 2), 5185, irandom_range(1, 2), 5199, irandom_range(0, 1), 5188, irandom_range(1, 2), 5181, irandom_range(2, 3), 5190, irandom_range(2, 4), 5191, irandom_range(1, 2), 5186, irandom_range(3, 6));
scr_selling_loot_singular_stock(701, 1620);
ds_list_add(selling_loot_object, 9690, 1);
ds_list_add(buying_loot_object, 9690, 0);

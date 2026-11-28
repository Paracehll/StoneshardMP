event_inherited();
scr_selling_loot_category("armor", irandom_range(1, 2), "weapon", irandom_range(1, 2), "Ring", irandom_range(2, 4), "Amulet", irandom_range(2, 4));
scr_selling_loot_object(5224, irandom_range(3, 4), 5222, irandom_range(0, 1), 5187, irandom_range(0, 2), 5177, irandom_range(2, 5), 5185, irandom_range(0, 1));
var _tierKey = scr_globaltile_reputation_get_tier();

if (_tierKey == "respect")
    ds_list_add(selling_loot_object, 3611, 1, 4830, 1, 7565, 1, 6292, 1, 4829, 1, 2777, 1);
else
    ds_list_add(selling_loot_object, 6292, 1, 4829, 1, 2777, 1);

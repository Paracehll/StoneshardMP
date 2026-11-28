event_inherited();
var _tierKey = scr_globaltile_reputation_get_tier();

if (_tierKey == "amity")
    Equipment_Tier_Min = 3;

_tierKey = scr_globaltile_reputation_get_tier();

if (_tierKey == "respect")
    Equipment_Tier_Min = 4;

scr_selling_loot_category("2hStaff", irandom_range(5, 6), "bow", irandom_range(5, 6), "crossbow", irandom_range(5, 6), "shield", irandom_range(5, 6));
scr_selling_loot_object(5277, 2, 5278, 2, 5279, 2, 5282, 2, 5283, 2, 5284, 2, 2836, 1);

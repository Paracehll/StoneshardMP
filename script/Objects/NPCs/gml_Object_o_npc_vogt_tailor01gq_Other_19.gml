event_inherited();
var _tierKey = scr_globaltile_reputation_get_tier();

if (_tierKey == "amity")
    Equipment_Tier_Min = 3;

_tierKey = scr_globaltile_reputation_get_tier();

if (_tierKey == "respect")
    Equipment_Tier_Min = 4;

scr_selling_loot_category("Head", irandom_range(4, 6), "Chest", irandom_range(4, 6), "Arms", irandom_range(4, 6), "Legs", irandom_range(4, 6), "Waist", irandom_range(4, 6), "Back", irandom_range(2, 4), "sling", irandom_range(6, 8));
scr_selling_loot_object(5041, 1, 5036, 1, 5045, 1, 1491, 1);

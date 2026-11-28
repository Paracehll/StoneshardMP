event_inherited();
var _tierKey = scr_globaltile_reputation_get_tier();

if (_tierKey == "amity")
    Equipment_Tier_Min = 3;

_tierKey = scr_globaltile_reputation_get_tier();

if (_tierKey == "respect")
    Equipment_Tier_Min = 4;

scr_selling_loot_category("Chest", irandom_range(4, 6), "Head", irandom_range(4, 6), "Legs", irandom_range(4, 6), "Arms", irandom_range(4, 6), "Waist", irandom_range(4, 6), "shield", irandom_range(4, 6), "sword", irandom_range(4, 6), "axe", irandom_range(4, 6), "mace", irandom_range(4, 6), "dagger", irandom_range(4, 6), "2hsword", irandom_range(4, 6), "spear", irandom_range(4, 6), "2hmace", irandom_range(4, 6), "2haxe", irandom_range(4, 6), "2hStaff", irandom_range(4, 6), "sling", irandom_range(4, 6));
scr_selling_loot_object(8009, 2, 5370, 2);

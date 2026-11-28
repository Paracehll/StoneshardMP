event_inherited();
var _location = scr_globaltile_get("Location");
scr_selling_loot_category("meat", irandom_range(2, 6), "hide", irandom_range(0, 2), choose("herb", "mushroom", "berry"), irandom_range(0, 1));

if (_location == "Mannshire" || _location == "Denbrie")
    scr_selling_loot_object(choose(5054, 3337, 3581, 9301), irandom_range(1, 2), choose(5080, 5085, 1472, 1620, 1773, 5094), irandom_range(0, 1), choose(5080, 5085, 1472, 1620, 1773, 5094), irandom_range(0, 1), choose(5228, 5230, 1403, 5226, 9553), irandom_range(0, 1), choose(5186, 5196, 5182, 5178), irandom_range(0, 1), choose(5186, 5196, 5182, 5178), irandom_range(0, 1), choose(5277, 5282), irandom_range(0, 1), choose(295), irandom_range(0, 1), choose(5091, 3445, 5105, 5087, 1495, 1936, 3066), irandom_range(0, 2));
else
    scr_selling_loot_object(choose(5054, 3337, 3581, 9301), irandom_range(1, 2), choose(5080, 5085, 1472, 1620, 1773, 5094), irandom_range(0, 1), choose(5080, 5085, 1472, 1620, 1773, 5094), irandom_range(0, 1), choose(5228, 5230, 1403, 5226, 9553), irandom_range(0, 1), choose(5186, 5196, 5182, 5178), irandom_range(0, 1), choose(5186, 5196, 5182, 5178), irandom_range(0, 1), choose(5277, 5282), irandom_range(0, 1), choose(295), irandom_range(0, 1));

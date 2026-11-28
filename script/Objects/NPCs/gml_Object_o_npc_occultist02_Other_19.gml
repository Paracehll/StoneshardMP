event_inherited();
var _tierKey = scr_globaltile_reputation_get_tier();

if (_tierKey == "respect")
    scr_selling_loot_singular_stock(4825);
else
    scr_selling_loot_singular_stock(4824);

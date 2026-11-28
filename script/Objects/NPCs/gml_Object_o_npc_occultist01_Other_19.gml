event_inherited();
var _tierKey = scr_globaltile_reputation_get_tier();

if (_tierKey == "respect")
    scr_selling_loot_singular_stock(7571);
else
    ds_list_add(selling_loot_object, 1002, 1);

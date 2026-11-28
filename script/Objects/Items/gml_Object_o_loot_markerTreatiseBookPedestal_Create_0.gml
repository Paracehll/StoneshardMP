event_inherited();
var _tier = string(irandom_range(1, scr_globaldungeonTierGet()));
isWeapon = false;
chance = 10;
loot = scr_inventory_add_consum_category("treatise", "", true, [_tier, _tier], true, false, false);

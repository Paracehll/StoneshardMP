event_inherited();
isWeapon = false;
chance = 0;
var _loot = scr_contract_get_value_for_dungeon("Contract_Loot");

if (_loot != -4)
{
    loot = __asset_get_index("o_loot_" + _loot);
    
    if (loot != -1)
        chance = 100;
}

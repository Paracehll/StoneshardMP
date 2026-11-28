event_inherited();
__dsDebuggerListClear(myfloor_list);
ds_list_add(myfloor_list, "S1", "S1", "S1", "S1");
target = -4;
occupation = "merchant";
scr_buying_loot_category("armor", "weapon", "jewelry", "commodity", "valuable", "book", "treatise", "material", "recipe", "schematic", "upgrade", "bag", "backpack", "comm_wheat", "comm_ale", "comm_wine", "comm_cider", "comm_timber", "comm_coal", "comm_salt");
scr_buying_loot_object(776, 2495, 2949, 3453, 2234, 7022, 5062);
scr_npc_gold_init(1000, 2000);
var _location = scr_globaltile_get("Location");

if (_location == "Mannshire" || _location == "Denbrie")
{
    Selling_Prices = 1.2;
    Equipment_Tier_Min = 2;
    Equipment_Tier_Max_Base = 3;
    scr_npc_gold_init(1200, 2000);
}
else
{
    Selling_Prices = 1.1;
    Equipment_Tier_Min = 2;
    Equipment_Tier_Max_Base = 2;
    scr_npc_gold_init(800, 1600);
}

Restock_Time = 24;
Equipment_Uncommon_Chance = 25;
Equipment_Rare_Chance = 10;
Wheat_BP = 1.1;
Salt_BP = 1.1;
Timber_BP = 1.1;
Coal_BP = 1.1;
Cider_BP = 1.1;
Wine_BP = 1.1;
Ale_BP = 1.1;
Wheat_BP_Mod += 0.05;
Salt_BP_Mod += 0.05;
Timber_BP_Mod += 0.05;
Coal_BP_Mod += 0.05;
Cider_BP_Mod += 0.05;
Wine_BP_Mod += 0.05;
Ale_BP_Mod += 0.05;
Commodity_SP_Mod = 2.5;
Valuable_SP_Mod = 1.5;
trade_tags = "aldor skadia nistra fjall brynn aldwynn maen elven magic common uncommon rare";
Trade_Hovers = true;

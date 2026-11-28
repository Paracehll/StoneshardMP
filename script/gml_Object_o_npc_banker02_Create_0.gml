event_inherited();
__dsDebuggerListClear(myfloor_list);
ds_list_add(myfloor_list, "T1", "T1", "T2", "T2");
time_period_night = time_period_day;
point = 0;
occupation = "banker";
scr_selling_loot_category(choose("food", "beverage", "alcohol", "junk"), irandom_range(0, 1));
scr_buying_loot_category("alcohol", "beverage", "medicine", "food", "jewelry", "valuable");
trade_tags = "aldor common";
chat = false;

if (global.allow_bankpurse_selling)
{
    ds_list_add(selling_loot_object, 4774, irandom_range(5, 10));
    ds_list_add(selling_loot_object, 414, irandom_range(1, 2));
    ds_list_add(selling_loot_object, 3282, irandom_range(1, 2));
}

if (global.allow_bankpurse_selling_velvet)
{
    if ((scr_globaltile_get("vault_is_open") && global.bankpurse_requiresvault) || !global.bankpurse_requiresvault)
    {
        ds_list_add(selling_loot_object, 9683, irandom_range(1, 5));
        ds_list_add(selling_loot_object, 2646, irandom_range(1, 3));
    }
}

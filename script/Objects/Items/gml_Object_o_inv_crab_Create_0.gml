event_inherited();
scr_consum_atr(172);
charge = 0;
loot_array = [9425];

if (scr_chance_value(25))
    loot_array = [9425, 9425];

flay_text = ds_list_find_value(global.context_menu, 98);

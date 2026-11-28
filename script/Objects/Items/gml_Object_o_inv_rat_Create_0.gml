event_inherited();
scr_consum_atr(172);
charge = 0;
loot_array = [4926];

if (scr_chance_value(35))
    loot_array = [4925];

flay_text = ds_list_find_value(global.context_menu, 98);

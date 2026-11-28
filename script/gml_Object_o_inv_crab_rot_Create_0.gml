event_inherited();
scr_consum_atr(172);
charge = 0;
loot_array = [4011];

if (scr_chance_value(50))
    loot_array = [4011, 4011];

flay_text = ds_list_find_value(global.context_menu, 98);

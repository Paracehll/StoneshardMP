event_inherited();
scr_consum_atr(69);
drop_gui_sound = 1147;
pickup_sound = 1149;
loot_array = [4926];

if (scr_chance_value(50))
    loot_array = [4925];

flay_text = ds_list_find_value(global.context_menu, 98);

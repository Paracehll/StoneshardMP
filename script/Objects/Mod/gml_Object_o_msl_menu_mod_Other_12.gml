event_inherited();

with (o_checkbox)
    event_user(1);

with (o_combobox)
    event_user(1);

with (o_slider)
    event_user(0);

ini_open("msl_menu_mod.ini");
ini_write_string("Bestiary", "bs_menu_hotkey", global.bs_menu_hotkey);
ini_write_string("Trader Lookup", "tl_menu_hotkey", global.tl_menu_hotkey);
ini_write_real("Trader Lookup", "tl_menu_sell_planner", global.tl_menu_sell_planner);
ini_write_real("Trader Lookup", "tl_menu_full_price", global.tl_menu_full_price);
ini_write_real("Trader Lookup", "tl_menu_restock_notice", global.tl_menu_restock_notice);
ini_close();

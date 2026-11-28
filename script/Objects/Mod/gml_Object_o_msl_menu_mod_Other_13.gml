event_inherited();
ini_open("msl_menu_mod.ini");
global.bs_menu_hotkey = ini_read_string("Bestiary", "bs_menu_hotkey", "0");
global.tl_menu_hotkey = ini_read_string("Trader Lookup", "tl_menu_hotkey", "0");
global.tl_menu_sell_planner = ini_read_real("Trader Lookup", "tl_menu_sell_planner", 1);
global.tl_menu_full_price = ini_read_real("Trader Lookup", "tl_menu_full_price", 1);
global.tl_menu_restock_notice = ini_read_real("Trader Lookup", "tl_menu_restock_notice", 1);
ini_close();

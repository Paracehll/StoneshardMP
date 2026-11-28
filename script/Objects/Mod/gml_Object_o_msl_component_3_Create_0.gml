event_inherited();
ini_open("msl_menu_mod.ini");
global.tl_menu_full_price = ini_read_real("Trader Lookup", "tl_menu_full_price", 1);
ini_close();
text = "Normal price in trade windows";
selected = global.tl_menu_full_price;

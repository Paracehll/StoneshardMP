event_inherited();
ini_open("msl_menu_mod.ini");
global.tl_menu_restock_notice = ini_read_real("Trader Lookup", "tl_menu_restock_notice", 1);
ini_close();
text = "Restock notices in the log";
selected = global.tl_menu_restock_notice;

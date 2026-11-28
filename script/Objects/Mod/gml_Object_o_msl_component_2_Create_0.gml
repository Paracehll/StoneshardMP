event_inherited();
ini_open("msl_menu_mod.ini");
global.tl_menu_sell_planner = ini_read_real("Trader Lookup", "tl_menu_sell_planner", 1);
ini_close();
text = "Best buyer on item tooltips";
selected = global.tl_menu_sell_planner;

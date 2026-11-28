event_inherited();
ini_open("msl_menu_mod.ini");
ini_section_delete("Bestiary");
ini_section_delete("Trader Lookup");
ini_close();
event_user(3);

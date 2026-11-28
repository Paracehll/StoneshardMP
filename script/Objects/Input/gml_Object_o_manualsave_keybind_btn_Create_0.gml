event_inherited();

if (!variable_global_exists("manualSaveToggleKey"))
{
    ini_open("manualsave.ini");
    global.manualSaveToggleKey = ini_read_real("settings", "toggleKey", 116);
    global.manualSaveToggleKey2 = ini_read_real("settings", "toggleKey2", -1);
    ini_write_real("settings", "toggleKey", global.manualSaveToggleKey);
    ini_write_real("settings", "toggleKey2", global.manualSaveToggleKey2);
    ini_close();
}

active = false;
is_secondary = false;
lastClickTime = -99999;

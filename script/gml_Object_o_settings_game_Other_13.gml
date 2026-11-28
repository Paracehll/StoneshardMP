if (file_exists("savedata.ini"))
{
    ini_open("savedata.ini");
    global.language = ini_read_real("settings", "language", 2);
    ini_close();
    ini_open("settings.ini");
    ini_write_real("main", "language", global.language);
    ini_close();
    file_delete("savedata.ini");
}

ini_open("settings.ini");
global.language = ini_read_real("main", "language", 2);
global.create_notes = ini_read_real("main", "inscriptions", 1);
global.spriteangle = ini_read_real("main", "sprite swing", 1);
global.damageinfo = ini_read_real("main", "show damage", 1);
global.screenshake = ini_read_real("main", "screen shake", 1);
global.hover_hide_trees = ini_read_real("main", "hover hide trees", 1);
global.auto_inventory_close = ini_read_real("main", "auto inventory close", 0);
global.show_hints = ini_read_real("main", "show hints", 1);
global.returnCamera = ini_read_real("main", "return camera", 1);
global.centerCamera = ini_read_real("main", "center camera", 0);
global.edgeCamera = ini_read_real("main", "edge camera", 0);
global.actionsLogVisible = ini_read_real("main", "visible logs", 1);
global.actionsLogCombine = ini_read_real("main", "combine logs", 1);
global.actionsLogDelay = ini_read_real("main", "delay logs", 1);
global.actionsLogBattle = ini_read_real("main", "battle logs", 0);
global.pickOnlyHighlighted = ini_read_real("main", "pick only highlighted", 0);
ini_close();

if (os_type != os_windows)
    global.edgeCamera = false;

var arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 13, 11, 14, 12];
var change_lang = true;

for (var i = 0; i < array_length(arr); i++)
{
    if (global.language == arr[i])
    {
        change_lang = false;
        break;
    }
}

if (change_lang)
{
    global.language = 2;
    ini_open("settings.ini");
    ini_write_real("main", "language", global.language);
    ini_close();
}

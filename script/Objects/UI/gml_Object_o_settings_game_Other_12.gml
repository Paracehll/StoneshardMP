event_inherited();
var _languagePrevious = global.language;

with (o_checkbox)
    event_user(1);

with (o_combobox)
    event_user(1);

ini_open("settings.ini");
ini_write_real("main", "language", global.language);
ini_write_real("main", "inscriptions", global.create_notes);
ini_write_real("main", "sprite swing", global.spriteangle);
ini_write_real("main", "show damage", global.damageinfo);
ini_write_real("main", "screen shake", global.screenshake);
ini_write_real("main", "hover hide trees", global.hover_hide_trees);
ini_write_real("main", "auto inventory close", global.auto_inventory_close);
ini_write_real("main", "show hints", global.show_hints);
ini_write_real("main", "return camera", global.returnCamera);
ini_write_real("main", "center camera", global.centerCamera);
ini_write_real("main", "edge camera", global.edgeCamera);
ini_write_real("main", "visible logs", global.actionsLogVisible);
ini_write_real("main", "combine logs", global.actionsLogCombine);
ini_write_real("main", "delay logs", global.actionsLogDelay);
ini_write_real("main", "battle logs", global.actionsLogBattle);
ini_write_real("main", "pick only highlighted", global.pickOnlyHighlighted);
ini_close();

if (room == global.mainMenuRoom && global.language != _languagePrevious)
{
    scr_fontsUpdate();
    
    with (instance_create_depth(-50, -50, 0, o_textLoader))
        event_user(1);
    
    with (o_mainMenuNavContainer)
        event_user(0);
    
    global.settingsMenuRecreate = true;
}

event_inherited();
ini_open("settings.ini");
ini_section_delete("main");
ini_close();

if (room == global.mainMenuRoom && global.language != 2)
{
    global.language = 2;
    scr_fontsUpdate();
    
    with (instance_create_depth(-50, -50, 0, o_textLoader))
        event_user(1);
    
    with (o_mainMenuNavContainer)
        event_user(0);
    
    global.settingsMenuRecreate = true;
}

event_user(3);

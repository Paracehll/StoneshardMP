function scr_cutscene_church_prologue_final_end()
{
    global.prologueTransition = true;
    scr_smoothRoomChange(-4, [14, 1]);
    scr_steam_achivment("The_Bitter_Beginning");
    ini_open("account.ini");
    ini_write_string("Prologue", "isComplete", "true");
    ini_close();
}

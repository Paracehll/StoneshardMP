function scr_dungeonRestartDungeon(arg0 = "", arg1 = true)
{
    if (arg0 != "")
        __show_debug_message("Restart place: " + string(arg0));
    
    canManualRestart = false;
    isRestart = true;
    
    with (o_dungeon_controller)
    {
        isManualRestart = !arg1;
        event_user(5);
    }
}

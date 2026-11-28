function scr_enterMarkersClear(arg0, arg1)
{
    if (0 || global.playerGridX == -4)
        exit;
    
    scr_globaltile_delete_list("enterMarkersList", arg0, arg1);
}

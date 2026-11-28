function scr_fogRegionOpen(arg0, arg1, arg2, arg3 = false, arg4 = false)
{
    if (!arg3)
    {
        arg0 = arg0 div 26;
        arg1 = arg1 div 26;
    }
    
    arg2 = math_round(arg2);
    
    with (o_fogrender)
    {
        __dsDebuggerListClear(tempTiles);
        
        if (arg4)
            global.fog_raycast.floodfill(arg0, arg1, fogmap, arg2, tempTiles);
        else
            global.fog_raycast.circle_to_list(arg0, arg1, arg2, tempTiles);
        
        fogTilesOpen(tempTiles);
        fogUpperToRedraw = true;
    }
}

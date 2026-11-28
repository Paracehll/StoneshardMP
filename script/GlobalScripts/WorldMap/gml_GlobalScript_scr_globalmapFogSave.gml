function scr_globalmapFogSave()
{
    if (!(0 || global.playerGridX == -4))
    {
        global.globalmapFogString = "";
        
        for (var _i = 0; _i < global.worldWidth; _i++)
        {
            for (var _j = 0; _j < global.worldHeight; _j++)
                global.globalmapFogString += string(ds_grid_get(global.globalmapFogGrid, _i, _j));
        }
        
        ds_map_set(ds_map_find_value(global.saveDataMap, "globalmapDataMap"), "fogString", global.globalmapFogString);
    }
}

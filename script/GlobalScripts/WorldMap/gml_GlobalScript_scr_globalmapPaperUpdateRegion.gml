function scr_globalmapPaperUpdateRegion(arg0, arg1 = true)
{
    if (!(0 || global.playerGridX == -4))
    {
        var _tilesArray = ds_map_find_value_ext(global.globalmapPaperRegionsMap, arg0, -1);
        
        if (_tilesArray != -1)
            scr_globalmapPaperUpdateArray(_tilesArray, arg1);
        else
            show_error_message("PAPER REGION ERROR", "Paper region with key " + string(arg0) + " not found!");
    }
}

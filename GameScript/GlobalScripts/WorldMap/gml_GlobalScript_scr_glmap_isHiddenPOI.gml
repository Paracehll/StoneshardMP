function scr_glmap_isHiddenPOI(arg0 = global.playerGridX, arg1 = global.playerGridY)
{
    var _tileLocation = scr_globaltile_get("Location", arg0, arg1);
    return _tileLocation == "OrderPrison" || _tileLocation == "WitchsHut" || _tileLocation == "OldSiegeCamp" || _tileLocation == "BrokenShip" || _tileLocation == "FuneralCave";
}

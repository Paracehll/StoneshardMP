function scr_glmap_isSpecialDungeon(arg0 = global.playerGridX, arg1 = global.playerGridY)
{
    var _tileLocation = scr_globaltile_get("Location", arg0, arg1);
    var _subtype = scr_globaltile_get("Subtype", arg0, arg1);
    
    if (_subtype == "Cave")
        return true;
    
    return _tileLocation == "AbadonedCrypt01" || _tileLocation == "AbadonedCrypt05" || _tileLocation == "AbadonedCrypt07" || _tileLocation == "AbadonedBastion01" || _tileLocation == "AbadonedBastion05" || _tileLocation == "AbadonedChurch06" || _tileLocation == "AbadonedChurch01";
}

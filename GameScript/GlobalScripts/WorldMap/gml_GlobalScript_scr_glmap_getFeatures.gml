function scr_glmap_getFeatures(arg0 = global.playerGridX, arg1 = global.playerGridY)
{
    var _roadDataArray = scr_globaltile_get("Road", arg0, arg1);
    var _roadType = is_array(_roadDataArray) ? _roadDataArray[UnknownEnum.Value_0] : "None";
    var _waterDataArray = scr_globaltile_get("Water", arg0, arg1);
    var _waterType = is_array(_waterDataArray) ? _waterDataArray[UnknownEnum.Value_0] : "None";
    var _tileType = scr_globaltile_get("Type", arg0, arg1, "N/A");
    var _tileIsOpen = scr_globaltile_get("isOpen", arg0, arg1, false);
    var _featuresArray = [];
    
    if (_roadType != "None")
        array_push(_featuresArray, _roadType);
    
    if (_waterType != "None" && _waterType != "Sea")
        array_push(_featuresArray, _waterType);
    
    if (_tileType == "RandomEncounter" && _tileIsOpen)
        array_push(_featuresArray, scr_globaltile_get("Class", arg0, arg1, "N/A"));
    
    return _featuresArray;
}

enum UnknownEnum
{
    Value_0
}

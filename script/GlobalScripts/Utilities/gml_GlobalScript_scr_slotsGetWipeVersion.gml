function scr_slotsGetWipeVersion(arg0 = "0.9.4.25")
{
    var _versionPartsArray = string_split_custom(arg0, ".", true);
    var _versionPartsArrayLength = array_length(_versionPartsArray);
    var _wipeVersion = "";
    
    for (var _i = 0; _i < 3; _i++)
        _wipeVersion += _versionPartsArray[_i];
    
    return _wipeVersion;
}

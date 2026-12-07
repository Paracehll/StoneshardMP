function scr_caravanAppearanceVerify(arg0, arg1)
{
    var _appearancePartsArray = scr_caravanAppearanceGetParts(arg0);
    var _appearancePartsArrayLength = array_length(_appearancePartsArray);
    
    if (scr_user_installed_dlc(arg1))
    {
        for (var _i = 0; _i < _appearancePartsArrayLength; _i++)
            scr_caravanAppearanceAdd(_appearancePartsArray[_i], arg0);
    }
    else
    {
        for (var _i = 0; _i < _appearancePartsArrayLength; _i++)
            scr_caravanAppearanceRemove(_appearancePartsArray[_i], arg0);
    }
}

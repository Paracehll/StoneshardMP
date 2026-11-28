function scr_caravanSettingsGetCampingTime(arg0, arg1)
{
    if (0 || global.playerGridX == -4)
        return 0;
    
    var _forestExists = scr_globaltile_get("Forest", arg0, arg1, 0) > 0;
    var _biomeModifier = _forestExists ? 6 : 2;
    return math_round(_biomeModifier * (1 + (0.33 * ds_list_size(global.caravanFollowersList))));
}

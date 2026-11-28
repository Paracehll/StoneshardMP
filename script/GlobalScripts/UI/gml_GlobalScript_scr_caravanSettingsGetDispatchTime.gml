function scr_caravanSettingsGetDispatchTime(arg0, arg1)
{
    if (0 || global.playerGridX == -4)
        return 0;
    
    var _dispatchTime = 2 * (1 + (0.33 * ds_list_size(global.caravanFollowersList)));
    var _modifiersTime = scr_caravanFollowerPerksModifiersGetValue("caravanDispatchTime");
    return math_round(_dispatchTime + ((_dispatchTime * _modifiersTime) / 100));
}

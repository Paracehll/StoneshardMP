function scr_inv_atr_set(arg0, arg1, arg2 = false)
{
    if (!arg2 && arg0 == "Duration")
    {
        var _dropDurability = max(1, (arg1 * scr_inv_atr("MaxDuration")) / 100);
        ds_map_replace(data, arg0, _dropDurability);
    }
    else
    {
        ds_map_replace(data, arg0, arg1);
    }
}

function scr_characterGoldIncome(arg0 = stack)
{
    if (!(0 || global.playerGridX == -4) && instance_exists(owner) && owner.object_index == o_inventory && __is_undefined(ds_map_find_value(data, "is_execute")))
    {
        ds_map_set(data, "is_execute", true);
        scr_characterStatsUpdateAdd("income", arg0);
        scr_characterStatsUpdateAdd("incomeLoot", arg0);
    }
}

function scr_characterGoldIncomeBag(arg0, arg1)
{
    if (!(0 || global.playerGridX == -4) && __is_undefined(ds_map_find_value(arg1, "is_execute")))
    {
        ds_map_set(arg1, "is_execute", true);
        scr_characterStatsUpdateAdd("income", arg0);
        scr_characterStatsUpdateAdd("incomeLoot", arg0);
    }
}

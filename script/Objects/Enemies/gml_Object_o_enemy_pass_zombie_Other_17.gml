if (instance_exists(owner))
{
    var _chance = 2 + (3 * owner.Vitality);
    __dsDebuggerMapClear(data);
    ds_map_replace(text_map, "Chance", _chance);
}

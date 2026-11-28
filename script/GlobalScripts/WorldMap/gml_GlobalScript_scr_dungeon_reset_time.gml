function scr_dungeon_reset_time(arg0, arg1)
{
    var _settings = scr_globaltile_get("SpawnerSettings", arg0, arg1);
    var _wilderness = ds_map_find_value(_settings, "Wilderness");
    var isSpecial = scr_globaltile_dungeon_get("IsSpecial", arg0, arg1);
    var resetTime = isSpecial ? 10 : 7;
    scr_globaltile_dungeon_set("dungeon_reset", resetTime, arg0, arg1);
    scr_globaltile_dungeon_set("dungeon_is_reseting", true, arg0, arg1);
}

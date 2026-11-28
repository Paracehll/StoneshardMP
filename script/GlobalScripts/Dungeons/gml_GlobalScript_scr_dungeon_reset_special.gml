function scr_dungeon_reset_special(arg0, arg1, arg2 = true)
{
    scr_dungeon_reset_preprocess(arg0, arg1, arg2);
    scr_globaltile_dungeon_set("dungeon_is_open", true, arg0, arg1);
    scr_globaltile_dungeon_set("boss_alive", true, arg0, arg1);
    scr_dungeon_boss_init(-4, "", arg0, arg1);
    scr_globaltile_dungeon_set("dungeon_reset", -4, arg0, arg1);
    scr_globaltile_dungeon_delete("dungeon_is_reseting", arg0, arg1);
}

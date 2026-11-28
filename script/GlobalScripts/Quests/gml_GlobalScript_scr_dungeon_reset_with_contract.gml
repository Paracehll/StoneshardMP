function scr_dungeon_reset_with_contract(arg0, arg1, arg2 = true)
{
    if (!scr_globaltile_dungeon_get("IsSpecial", arg0, arg1))
    {
        scr_dungeon_reset_preprocess(arg0, arg1);
        scr_globaltile_dungeon_set("dungeon_is_open", true, arg0, arg1);
        scr_globaltile_dungeon_set("boss_alive", true, arg0, arg1);
        
        if (arg2)
        {
            with (o_time_controller)
            {
                contract_faction = scr_globaltile_dungeon_get("dungeon_faction", arg0, arg1);
                event_user(1);
                contract_faction = -4;
            }
        }
        
        scr_globaltile_dungeon_set("dungeon_reset", 0, arg0, arg1);
    }
    else
    {
        scr_dungeon_reset_special(arg0, arg1);
    }
}

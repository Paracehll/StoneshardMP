event_inherited();

if (is_full_destroy)
{
    if (scr_quest_get_progress("Escape the Dungeon", "Kill the Guard") == 0)
    {
        with (o_hint)
            event_user(15);
        
        scr_quest_next_target("Escape the Dungeon");
    }
    
    var range = random_range(60, 85);
    
    with (scr_weapon_loot(choose("Shiv"), x, y, 100, UnknownEnum.Value_1))
        scr_inv_atr_set("Duration", range);
}

enum UnknownEnum
{
    Value_1 = 1
}

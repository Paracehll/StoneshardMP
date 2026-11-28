function scr_tutorial_cutscene_3()
{
    scr_quest_next_target("Escape the Dungeon");
    ds_map_replace(o_player.Body_Parts_map, "rlegs", 45);
    scr_atr_incr("Pain", 25);
    scr_injuryChange(5376, "rlegs", -1);
    
    with (o_player)
    {
        if (HP > 50)
            scr_simple_damage(id, abs(HP - 50));
    }
    
    return true;
}

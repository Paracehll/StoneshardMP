function scr_cutscene_church_prolog2()
{
    scr_camera_set_target(5376);
    scr_quest_next_target("Escape the Dungeon");
    
    with (o_statueofsacrifice)
        can_broke = true;
    
    with (o_vampire_archont)
    {
        scr_skill_set_animation(7694, "orb", 0);
        instance_create_depth(403, 359, 0, o_churchorbbirth);
        is_battle = true;
        scr_agred(100);
    }
    
    instance_create_depth(248, 473, 0, o_phantomwall);
    
    with (o_music_controller)
        event_user(2);
}

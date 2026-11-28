function scr_cutscene_church_badend_final2()
{
    with (instance_create_depth(x, y, 0, o_NPC_cutscene_turn_controller))
        alarm[1] = room_speed * 5;
    
    with (o_churchdoubledoor)
        event_user(0);
    
    with (o_dialogue)
    {
        dialogue_ended = false;
        instance_destroy();
    }
}

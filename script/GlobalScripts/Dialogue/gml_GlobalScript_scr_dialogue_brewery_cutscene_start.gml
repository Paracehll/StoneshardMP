function scr_dialogue_brewery_cutscene_start()
{
    scr_cutscene_start();
    scr_quest_set_progress("Brewery", "BreweryFind", 1);
    var _kromm = -4;
    
    with (o_npc_kromm)
    {
        state = "idle";
        scr_update_FSM_NPC();
        _kromm = id;
    }
    
    with (_kromm)
    {
        scr_camera_set_target(id);
        
        with (instance_create_depth(0, 0, 0, o_GatheringCaravan_KrommWalk_controller))
            target = _kromm;
    }
    
    with (o_brewery_npc)
    {
        if (object_index != o_npc_kromm)
            state = "idle";
    }
}
